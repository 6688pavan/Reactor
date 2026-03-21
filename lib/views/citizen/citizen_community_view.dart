import 'package:flutter/material.dart';
import '../../widgets/channel_selector.dart';
import '../../widgets/chat_bubble.dart';
import '../../services/mesh_service.dart';
import '../../services/language_service.dart';
import '../../widgets/spinning_refresh_icon.dart';

class CitizenCommunityView extends StatefulWidget {
  const CitizenCommunityView({Key? key}) : super(key: key);
  @override
  State<CitizenCommunityView> createState() => _CitizenCommunityViewState();
}

class _CitizenCommunityViewState extends State<CitizenCommunityView> {
  final MeshService _meshService = MeshService();
  String selectedChannel = 'main';
  String message = '';

  List<Map<String, dynamic>> get channels => [
    {'id': 'main',    'label': LanguageService().tr('channel_main'),    'unread': 0},
    {'id': 'food',    'label': LanguageService().tr('channel_food'),    'unread': 0},
    {'id': 'shelter', 'label': LanguageService().tr('channel_shelter'), 'unread': 0},
    {'id': 'water',   'label': LanguageService().tr('channel_water'),   'unread': 0},
    {'id': 'medical', 'label': LanguageService().tr('channel_medical'), 'unread': 0},
  ];

  late TextEditingController _textController;


  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _meshService.addListener(_onMeshUpdate);
    LanguageService().currentLocale.addListener(_onLocaleChange);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _meshService.init("Citizen-${DateTime.now().second}");
    });
  }

  void _onMeshUpdate() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _textController.dispose();
    _meshService.removeListener(_onMeshUpdate);
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  void _sendMessage() {
    if (_textController.text.trim().isEmpty) return;
    _meshService.broadcastMessage(_textController.text.trim());
    _textController.clear();
    message = '';
  }

  @override
  Widget build(BuildContext context) {
    // Build display messages from mesh
    final List<dynamic> displayMessages = [
      ..._meshService.messages.map((m) {
        final sender = m['sender'] ?? '';
        final isMe   = sender == 'You';
        final isSOS  = m['isSOS'] == '1';
        final raw    = m['time'] ?? '';
        final timeStr = (raw.contains('T') && raw.length >= 16)
            ? raw.substring(11, 16)
            : (raw.length > 5 ? raw.substring(0, 5) : raw);
        return {
          'id':      m['id'] ?? m.hashCode.toString(),
          'type':    isMe ? 'me' : 'responder',
          'sender':  sender,
          'content': m['content'] ?? '',
          'time':    timeStr,
          'avatar':  isMe ? 'YO' : (sender.isNotEmpty ? sender[0].toUpperCase() : '?'),
          'isSOS':   isSOS,
          if (m['lat'] != null) 'lat': m['lat'],
          if (m['lng'] != null) 'lng': m['lng'],
        };
      }).toList().reversed,
    ];

    return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // ── Header ──────────────────────────────────────────────
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          LanguageService().tr('community_hub'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.hub, color: Colors.white, size: 15),
                              const SizedBox(width: 5),
                              Text(
                                'Mesh: ${_meshService.connectedDevicesCount} Peers',
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                              const SizedBox(width: 6),
                              SpinningRefreshIcon(
                                isRefreshing: _meshService.isRefreshing,
                                onTap: () => _meshService.refresh(),
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      LanguageService().tr('auto_connected_mesh'),
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),

              // ── Channel selector ───────────────────────────────────
              Container(
                alignment: Alignment.centerLeft,
                child: ChannelSelector(
                  channels: channels,
                  selected: selectedChannel,
                  onChannelSelected: (id) => setState(() => selectedChannel = id),
                ),
              ),
              const Divider(height: 1),

              // ── Messages list ──────────────────────────────────────
              Expanded(
                child: displayMessages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.wifi_tethering, size: 48, color: Colors.blue.shade200),
                            const SizedBox(height: 10),
                            Text(
                              LanguageService().tr('no_messages_yet'),
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey.shade500),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        reverse: true,
                        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                        itemCount: displayMessages.length,
                        itemBuilder: (ctx, i) => ChatBubble(msg: displayMessages[i]),
                      ),
              ),

              // ── Input row ──────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            decoration: InputDecoration(
                              hintText: LanguageService().tr('type_message'),
                              border: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(12)),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFE3F2FD),
                            ),
                            onChanged: (v) => message = v,
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                        const SizedBox(width: 7),
                        ElevatedButton(
                          onPressed: _sendMessage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1565C0),
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(13),
                          ),
                          child: const Icon(Icons.send, size: 18, color: Colors.white),
                        ),
                      ],
                    ),
                    // Quick hashtag chips
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final tag in ['#FloodHelp', '#SafeZone', '#NeedHelp', '#ResponderNearMe'])
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3),
                                child: ActionChip(
                                  label: Text(tag, style: const TextStyle(fontSize: 11, color: Color(0xFF1565C0))),
                                  backgroundColor: Colors.blue.shade50,
                                  onPressed: () {
                                    _textController.text = '${_textController.text} $tag '.trimLeft();
                                    _textController.selection = TextSelection.fromPosition(
                                      TextPosition(offset: _textController.text.length),
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withValues(alpha: 0.15),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 3),
              Text(label, style: TextStyle(color: color, fontSize: 12)),
              Text(value,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
