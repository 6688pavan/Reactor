import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../services/mesh_service.dart';
import '../../services/language_service.dart';

class _Msg {
  final String text;
  final bool ai;
  final List<String>? options;
  _Msg(this.text, {this.ai = true, this.options});
}

String _t(String k) => LanguageService().tr(k);

class CitizenSOSChatView extends StatefulWidget {
  const CitizenSOSChatView({Key? key}) : super(key: key);
  @override
  State<CitizenSOSChatView> createState() => _CitizenSOSChatViewState();
}

class _CitizenSOSChatViewState extends State<CitizenSOSChatView> {
  late List<_Msg> history;
  int step = 0; // 0=need, 1=location, 2=photo, 3=submitting, 4=done
  String? selectedNeed;

  // Location state
  double? _lat;
  double? _lng;
  String _detectedLocation = 'Locating…';
  bool _locationReady = false;

  String input = '';
  bool photoUploaded = false;
  bool _sosBroadcast = false;
  final TextEditingController _controller = TextEditingController();
  final MeshService _mesh = MeshService();

  @override
  void initState() {
    super.initState();
    history = [
      _Msg(
        _t('sos_welcome'),
        options: [
          _t('sos_need_food'),
          _t('sos_need_shelter'),
          _t('sos_need_water'),
          _t('sos_need_medical'),
          _t('sos_need_clothes'),
        ],
      ),
    ];
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        if (!mounted) return;
        setState(() {
          _detectedLocation = 'Location unavailable';
          _locationReady = true;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      if (!mounted) return;
      setState(() {
        _lat = pos.latitude;
        _lng = pos.longitude;
        _detectedLocation =
            '${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)}';
        _locationReady = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _detectedLocation = 'Location unavailable';
        _locationReady = true;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void handleNeedSelect(String n) {
    if (!mounted) return;
    setState(() {
      history.add(_Msg(n, ai: false));
      selectedNeed = n;
      step = 1;
    });
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() => history.add(
            _Msg(_t('sos_need_confirm').replaceAll('{need}', n.toLowerCase())),
          ));
      Future.delayed(const Duration(milliseconds: 1300), () {
        if (!mounted) return;
        setState(() {
          history.add(_Msg(
            '${_t('sos_location_verified').replaceAll('{loc}', _detectedLocation)} ${_t('sos_photo_request')}',
            options: [_t('sos_upload_photo'), _t('sos_skip')],
          ));
          step = 2;
        });
      });
    });
  }

  void handlePhotoUpload() {
    if (!mounted) return;
    setState(() {
      photoUploaded = true;
      history.add(_Msg('📷 ${_t('sos_photo_uploaded')}', ai: false));
      step = 3;
    });
    Future.delayed(const Duration(milliseconds: 850), () {
      if (!mounted) return;
      setState(() => history.add(_Msg(_t('sos_analyzing'))));
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (!mounted) return;
        setState(() {
          history.add(_Msg(_t('sos_request_submitted_photo')));
          step = 4;
        });
        _broadcastSOSToMesh();
      });
    });
  }

  void handleSkipPhoto() {
    if (!mounted) return;
    setState(() {
      history.add(_Msg(_t('sos_skip'), ai: false));
      step = 3;
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => history.add(_Msg(_t('sos_submitting'))));
      Future.delayed(const Duration(milliseconds: 1600), () {
        if (!mounted) return;
        setState(() {
          history.add(_Msg(_t('sos_request_submitted')));
          step = 4;
        });
        _broadcastSOSToMesh();
      });
    });
  }

  void sendUserInput() {
    if (input.trim().isEmpty) return;
    if (!mounted) return;
    setState(() {
      history.add(_Msg(input, ai: false));
      input = '';
      _controller.clear();
    });
    Future.delayed(const Duration(milliseconds: 850), () {
      if (!mounted) return;
      setState(() => history.add(_Msg(_t('sos_reactor_contact_soon'))));
    });
  }

  void _broadcastSOSToMesh() {
    if (_sosBroadcast) return;
    _sosBroadcast = true;
    _mesh.broadcastSOS(
      need: selectedNeed ?? 'help',
      location: _detectedLocation,
      hasPhoto: photoUploaded,
      lat: _lat,
      lng: _lng,
    );
    Future.delayed(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      setState(() => history.add(
            _Msg('📡 ${_t('sos_broadcast_message')}', ai: true),
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.red, Colors.deepOrange]),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(10, 22, 10, 11),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Icon(Icons.warning_amber, color: Colors.white),
                const SizedBox(width: 7),
                Text(
                  _t('ai_emergency_support'),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17),
                ),
                const Spacer(),
                Row(children: [
                  ListenableBuilder(
                    listenable: _mesh,
                    builder: (_, __) => Row(children: [
                      Icon(Icons.hub,
                          color: _mesh.isConnected
                              ? Colors.greenAccent
                              : Colors.white54,
                          size: 14),
                      const SizedBox(width: 4),
                      Text('${_mesh.connectedDevicesCount} ${_t('sos_peers')}',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 11)),
                    ]),
                  ),
                ]),
              ]),
            ),

            // GPS status banner while locating
            if (!_locationReady)
              Container(
                color: Colors.orange.shade100,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(children: [
                  const SizedBox(width: 14, height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2)),
                  const SizedBox(width: 8),
                  Text('Detecting your location…',
                      style: TextStyle(color: Colors.orange.shade900, fontSize: 12)),
                ]),
              ),

            // Emergency mode banner
            Container(
              color: Colors.red.shade100,
              padding: const EdgeInsets.all(8),
              child: Row(children: [
                const Icon(Icons.warning, color: Colors.red, size: 16),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    _t('sos_emergency_mode_banner'),
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ]),
            ),

            // Chat history
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                itemCount: history.length,
                itemBuilder: (ctx, i) {
                  final m = history[i];
                  return m.ai
                      ? _AIBubble(msg: m)
                      : _UserBubble(text: m.text);
                },
              ),
            ),

            // Input area — disabled until location resolves
            if (step < 4)
              Container(
                color: Colors.white,
                padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8, top: 6),
                child: Row(children: [
                  IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}, color: Colors.grey),
                  IconButton(icon: const Icon(Icons.image), onPressed: () {}, color: Colors.grey),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(hintText: _t('sos_type_message')),
                      onChanged: (v) => setState(() => input = v),
                      controller: _controller,
                      onSubmitted: (_) => sendUserInput(),
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.mic), onPressed: () {}, color: Colors.grey),
                  FloatingActionButton(
                    heroTag: 'sos_send',
                    backgroundColor: Colors.blue,
                    mini: true,
                    onPressed: sendUserInput,
                    child: const Icon(Icons.send),
                  ),
                ]),
              ),

            // Completion banner
            if (step == 4)
              Container(
                color: Colors.green.shade50,
                padding: const EdgeInsets.all(15),
                child: Row(children: [
                  const Icon(Icons.verified, color: Colors.green),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Text(
                      _t('sos_completion_banner'),
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ─────────────────────────────────────────────────────────────

class _AIBubble extends StatefulWidget {
  final _Msg msg;
  const _AIBubble({required this.msg});
  @override
  State<_AIBubble> createState() => _AIBubbleState();
}

class _AIBubbleState extends State<_AIBubble> {
  _CitizenSOSChatViewState get _state =>
      context.findAncestorStateOfType<_CitizenSOSChatViewState>()!;

  @override
  Widget build(BuildContext context) {
    final m = widget.msg;
    final state = _state;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          backgroundColor: Colors.blue,
          child: Icon(Icons.warning, color: Colors.white),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 1),
                child: Text(m.text, style: const TextStyle(fontSize: 13)),
              ),
              if (m.options != null)
                Wrap(
                  spacing: 7,
                  children: [
                    for (final o in m.options!)
                      // Disable need buttons until GPS is ready
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (state.step == 0 && !state._locationReady)
                              ? Colors.grey
                              : Colors.blue,
                        ),
                        onPressed: (state.step == 0 && !state._locationReady)
                            ? null
                            : () {
                                if (state.step == 0) {
                                  state.handleNeedSelect(o);
                                } else if (state.step == 2) {
                                  if (o == LanguageService().tr('sos_upload_photo')) {
                                    state.handlePhotoUpload();
                                  } else {
                                    state.handleSkipPhoto();
                                  }
                                }
                              },
                        child: Text(o),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UserBubble extends StatelessWidget {
  final String text;
  const _UserBubble({required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 1),
            child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
          ),
        ),
      ],
    );
  }
}
