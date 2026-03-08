import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:nearby_connections/nearby_connections.dart';
import 'package:permission_handler/permission_handler.dart';

/// Packet type constants for the internal mesh protocol.
class _PktType {
  static const String chat           = 'chat';
  static const String historyRequest = 'history_request';
  static const String historyReply   = 'history_reply';
}

class MeshMessage {
  final String id;
  final String sender;
  final String content;
  final String time;
  final bool isSOS;

  MeshMessage({
    required this.id,
    required this.sender,
    required this.content,
    required this.time,
    this.isSOS = false,
  });

  Map<String, String> toMap() => {
    'id': id,
    'sender': sender,
    'content': content,
    'time': time,
    'isSOS': isSOS ? '1' : '0',
  };

  factory MeshMessage.fromMap(Map<String, dynamic> m) => MeshMessage(
    id: m['id'] as String,
    sender: m['sender'] as String? ?? 'Unknown',
    content: m['content'] as String? ?? '',
    time: m['time'] as String? ?? '',
    isSOS: (m['isSOS'] as String?) == '1',
  );
}

class MeshService extends ChangeNotifier {
  static final MeshService _instance = MeshService._internal();
  factory MeshService() => _instance;
  MeshService._internal();

  final Strategy _strategy = Strategy.P2P_CLUSTER;
  String? _userName;

  // Connected endpoints: endpointId -> endpointName
  final Map<String, String> _connectedEndpoints = {};

  // Deduplication set — keyed by message id
  final Set<String> _seenMessageIds = {};

  // ── Session message store ──────────────────────────────────────────────────
  // Keyed by message id for O(1) dedup on merge.
  final Map<String, MeshMessage> _messageMap = {};

  /// All messages in chronological insertion order for the UI.
  List<Map<String, String>> get messages =>
      _messageMap.values.map((m) => m.toMap()).toList();

  bool _isAdvertising = false;
  bool _isDiscovering = false;

  bool get isConnected => _connectedEndpoints.isNotEmpty;
  int  get connectedDevicesCount => _connectedEndpoints.length;

  // ── Permissions ────────────────────────────────────────────────────────────
  Future<bool> checkPermissions() async {
    final statuses = await [
      Permission.location,
      Permission.bluetooth,
      Permission.bluetoothAdvertise,
      Permission.bluetoothConnect,
      Permission.bluetoothScan,
      Permission.nearbyWifiDevices,
    ].request();
    return statuses.values.every((s) => s.isGranted);
  }

  // ── Init ───────────────────────────────────────────────────────────────────
  Future<void> init(String userName) async {
    if (_isAdvertising || _isDiscovering) return;
    _userName = userName;
    final granted = await checkPermissions();
    if (!granted) {
      debugPrint('MeshService: permissions not granted');
      return;
    }
    startAdvertising();
    startDiscovery();
  }

  Future<void> startAdvertising() async {
    if (_isAdvertising) return;
    try {
      final ok = await Nearby().startAdvertising(
        _userName ?? 'Unknown',
        _strategy,
        onConnectionInitiated: _onConnectionInitiated,
        onConnectionResult: _onConnectionResult,
        onDisconnected: _onDisconnected,
        serviceId: 'com.aciyls.responder',
      );
      _isAdvertising = ok;
      notifyListeners();
    } catch (e) {
      debugPrint('MeshService advertising error: $e');
    }
  }

  Future<void> startDiscovery() async {
    if (_isDiscovering) return;
    try {
      final ok = await Nearby().startDiscovery(
        _userName ?? 'Unknown',
        _strategy,
        onEndpointFound: _onEndpointFound,
        onEndpointLost: _onEndpointLost,
        serviceId: 'com.aciyls.responder',
      );
      _isDiscovering = ok;
      notifyListeners();
    } catch (e) {
      debugPrint('MeshService discovery error: $e');
    }
  }

  void stopAll() {
    Nearby().stopAdvertising();
    Nearby().stopDiscovery();
    Nearby().stopAllEndpoints();
    _connectedEndpoints.clear();
    _seenMessageIds.clear();
    _isAdvertising = false;
    _isDiscovering = false;
    notifyListeners();
  }

  // ── Connection callbacks ───────────────────────────────────────────────────
  void _onEndpointFound(String id, String name, String svc) {
    Nearby().requestConnection(
      _userName ?? 'Unknown', id,
      onConnectionInitiated: _onConnectionInitiated,
      onConnectionResult: _onConnectionResult,
      onDisconnected: _onDisconnected,
    );
  }

  void _onEndpointLost(String? id) {}

  void _onConnectionInitiated(String endpointId, ConnectionInfo info) {
    Nearby().acceptConnection(
      endpointId,
      onPayLoadRecieved: _onPayloadReceived,
    );
  }

  void _onConnectionResult(String endpointId, Status status) {
    if (status == Status.CONNECTED) {
      _connectedEndpoints[endpointId] = 'Peer $endpointId';
      notifyListeners();
      // ── Send history request to the newly-joined peer ──────────────────
      _sendRaw(endpointId, {'type': _PktType.historyRequest});
    } else {
      _connectedEndpoints.remove(endpointId);
      notifyListeners();
    }
  }

  void _onDisconnected(String endpointId) {
    _connectedEndpoints.remove(endpointId);
    notifyListeners();
  }

  // ── Payload handler ────────────────────────────────────────────────────────
  void _onPayloadReceived(String endpointId, Payload payload) {
    if (payload.type != PayloadType.BYTES) return;
    try {
      final raw = String.fromCharCodes(payload.bytes!);
      final Map<String, dynamic> packet = jsonDecode(raw);
      final type = packet['type'] as String? ?? _PktType.chat;

      switch (type) {
        // ── History request: send our full log back ──────────────────────
        case _PktType.historyRequest:
          _sendRaw(endpointId, {
            'type': _PktType.historyReply,
            'messages': _messageMap.values.map((m) => m.toMap()).toList(),
          });
          break;

        // ── History reply: merge messages we don't already have ──────────
        case _PktType.historyReply:
          final rawMsgs = packet['messages'] as List<dynamic>? ?? [];
          bool changed = false;
          for (final entry in rawMsgs) {
            final msg = MeshMessage.fromMap(entry as Map<String, dynamic>);
            if (!_messageMap.containsKey(msg.id)) {
              _messageMap[msg.id] = msg;
              _seenMessageIds.add(msg.id);
              changed = true;
            }
          }
          if (changed) notifyListeners();
          break;

        // ── Normal chat message (with flooding) ──────────────────────────
        default:
          final msgId = packet['id'] as String?;
          if (msgId == null) break;
          if (_seenMessageIds.contains(msgId)) break; // duplicate — drop
          _seenMessageIds.add(msgId);

          final msg = MeshMessage(
            id: msgId,
            sender: packet['sender'] as String? ?? 'Unknown',
            content: packet['content'] as String? ?? '',
            time: packet['time'] as String? ?? '',
            isSOS: (packet['isSOS'] as String?) == '1',
          );
          _messageMap[msgId] = msg;
          notifyListeners();

          // Flood: relay to all other peers if TTL allows
          final ttl = (packet['ttl'] as int?) ?? 0;
          if (ttl > 0) {
            packet['ttl'] = ttl - 1;
            final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
            for (final otherId in _connectedEndpoints.keys) {
              if (otherId != endpointId) {
                Nearby().sendBytesPayload(otherId, bytes);
              }
            }
          }
          break;
      }
    } catch (e) {
      debugPrint('MeshService parse error: $e');
    }
  }

  // ── Public API ─────────────────────────────────────────────────────────────

  /// Broadcast a regular chat message to all peers.
  void broadcastMessage(String content) {
    final id = '${DateTime.now().millisecondsSinceEpoch}${_userName ?? 'u'}';
    _seenMessageIds.add(id);

    final msg = MeshMessage(
      id: id,
      sender: 'You',
      content: content,
      time: DateTime.now().toIso8601String(),
    );
    _messageMap[id] = msg;
    notifyListeners();

    if (_connectedEndpoints.isEmpty) return;

    final packet = {
      'type': _PktType.chat,
      'id': id,
      'sender': _userName ?? 'You',
      'content': content,
      'time': msg.time,
      'isSOS': '0',
      'ttl': 5,
    };
    _sendToAll(packet);
  }

  /// Broadcast a formatted SOS alert to the community chat.
  /// Called automatically when the citizen SOS wizard completes.
  void broadcastSOS({
    required String need,
    required String location,
    required bool hasPhoto,
    String senderName = 'Citizen',
  }) {
    final id = 'sos_${DateTime.now().millisecondsSinceEpoch}${_userName ?? 'u'}';
    final timeStr = DateTime.now().toIso8601String();
    final photoNote = hasPhoto ? ' (photo attached)' : '';
    final content =
        '🆘 SOS ALERT — $senderName needs $need at $location$photoNote. '
        'Nearest reactors, please respond immediately.';

    _seenMessageIds.add(id);

    final msg = MeshMessage(
      id: id,
      sender: _userName ?? senderName,
      content: content,
      time: timeStr,
      isSOS: true,
    );
    _messageMap[id] = msg;
    notifyListeners();

    final packet = {
      'type': _PktType.chat,
      'id': id,
      'sender': _userName ?? senderName,
      'content': content,
      'time': timeStr,
      'isSOS': '1',
      'ttl': 7, // SOS gets higher TTL for wider propagation
    };
    _sendToAll(packet);
  }

  // ── Internals ──────────────────────────────────────────────────────────────
  void _sendRaw(String endpointId, Map<String, dynamic> packet) {
    try {
      final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
      Nearby().sendBytesPayload(endpointId, bytes);
    } catch (e) {
      debugPrint('MeshService _sendRaw error: $e');
    }
  }

  void _sendToAll(Map<String, dynamic> packet) {
    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(packet)));
    for (final id in _connectedEndpoints.keys) {
      Nearby().sendBytesPayload(id, bytes);
    }
  }
}
