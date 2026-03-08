import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../widgets/filter_chip_bar.dart';
import '../widgets/facility_marker.dart';
import '../services/language_service.dart';
import '../widgets/sos_pin.dart';
import '../widgets/sos_details_card.dart';
import '../widgets/legend_card.dart';

class MapView extends StatefulWidget {
  const MapView({Key? key}) : super(key: key);
  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> with TickerProviderStateMixin {
  String filter = 'all';
  Map<String, IconData> filterIcons = {
    'all': Icons.location_pin,
    'food': Icons.restaurant,
    'shelter': Icons.home,
    'water': Icons.opacity,
    'medical': Icons.healing,
    'clothes': Icons.checkroom,
  };

  // Fallback: Ho Chi Minh City
  final LatLng _fallback = const LatLng(10.7769, 106.7009);
  LatLng? _myLocation;
  bool _locating = true;
  String? _locationError;

  late List<Map<String, dynamic>> sosPoints;
  late List<Map<String, dynamic>> facilities;

  final MapController _mapController = MapController();

  // Pulse animation for location dot
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.7, end: 1.3).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _buildDemoData(_fallback); // placeholder until real location arrives

    LanguageService().currentLocale.addListener(_onLocaleChange);
    _fetchLocation();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _locationError = 'Location permission permanently denied.';
          _locating = false;
        });
        return;
      }
      if (permission == LocationPermission.denied) {
        setState(() {
          _locationError = 'Location permission denied.';
          _locating = false;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final loc = LatLng(pos.latitude, pos.longitude);
      setState(() {
        _myLocation = loc;
        _locating = false;
        _buildDemoData(loc); // reposition SOS pins around real location
      });

      // Give the map a moment to build before moving
      await Future.delayed(const Duration(milliseconds: 300));
      if (mounted) {
        _mapController.move(loc, 15.0);
      }
    } catch (e) {
      setState(() {
        _locationError = 'Could not get location.';
        _locating = false;
      });
    }
  }

  /// Generates demo SOS pins and facilities scattered around [center].
  /// Offsets are in degrees: ~0.001° ≈ 111 m at equator.
  void _buildDemoData(LatLng center) {
    final lat = center.latitude;
    final lng = center.longitude;
    sosPoints = [
      {'id':1,'type':'medical', 'urgency':'high',   'lat':lat+0.0011,'lng':lng-0.0019,'name':'Alex R.','distance':'0.2 km'},
      {'id':2,'type':'food',    'urgency':'medium',  'lat':lat-0.0014,'lng':lng+0.0020,'name':'Jamie L.','distance':'0.3 km'},
      {'id':3,'type':'shelter', 'urgency':'high',   'lat':lat+0.0006,'lng':lng+0.0030,'name':'Sam K.','distance':'0.4 km'},
      {'id':4,'type':'water',   'urgency':'medium',  'lat':lat-0.0029,'lng':lng+0.0001,'name':'Taylor M.','distance':'0.5 km'},
      {'id':5,'type':'clothes', 'urgency':'low',    'lat':lat+0.0021,'lng':lng-0.0020,'name':'Jordan P.','distance':'0.6 km'},
      {'id':6,'type':'medical', 'urgency':'high',   'lat':lat-0.0009,'lng':lng+0.0040,'name':'Casey W.','distance':'0.4 km'},
    ];
    facilities = [
      {'type':'team',    'lat':lat-0.0040,'lng':lng+0.0050,'label':'Rescue Team Alpha'},
      {'type':'depot',   'lat':lat+0.0031,'lng':lng-0.0050,'label':'Supply Depot'},
      {'type':'shelter', 'lat':lat-0.0020,'lng':lng-0.0040,'label':'Emergency Shelter'},
    ];
  }

  Map<String, dynamic>? selectedPoint;

  LatLng get _effectiveCenter => _myLocation ?? _fallback;

  @override
  Widget build(BuildContext context) {
    final filters = [
      FilterChipItem(id:'all',  label:LanguageService().tr('all_alerts'), icon:filterIcons['all']!),
      FilterChipItem(id:'food', label:LanguageService().tr('food'),       icon:filterIcons['food']!),
      FilterChipItem(id:'shelter',label:LanguageService().tr('shelter'),  icon:filterIcons['shelter']!),
      FilterChipItem(id:'water',  label:LanguageService().tr('water'),    icon:filterIcons['water']!),
      FilterChipItem(id:'medical',label:LanguageService().tr('medical'),  icon:filterIcons['medical']!),
      FilterChipItem(id:'clothes',label:LanguageService().tr('clothes'),  icon:filterIcons['clothes']!),
    ];
    var filteredSos = filter == 'all'
        ? sosPoints
        : sosPoints.where((p) => p['type'] == filter).toList();

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(children: [
              // ── Gradient header ──────────────────────────────────
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(LanguageService().tr('live_map'),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                        Text('${filteredSos.length} ${LanguageService().tr('active_sos')}',
                            style: TextStyle(color: Colors.blue[50], fontSize: 13)),
                        if (_myLocation != null)
                          Text(
                            '📍 ${_myLocation!.latitude.toStringAsFixed(4)}°, ${_myLocation!.longitude.toStringAsFixed(4)}°',
                            style: const TextStyle(color: Colors.white70, fontSize: 11),
                          ),
                        if (_locationError != null)
                          Text(_locationError!, style: const TextStyle(color: Colors.orangeAccent, fontSize: 11)),
                      ],
                    ),
                    IconButton(
                      onPressed: () => _mapController.move(_effectiveCenter, 15.0),
                      icon: const Icon(Icons.my_location, color: Colors.white),
                      tooltip: 'My Location',
                    ),
                  ],
                ),
              ),
              // ── Filter bar ───────────────────────────────────────
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
                child: FilterChipBar(
                  filters: filters,
                  selectedId: filter,
                  onSelected: (v) => setState(() => filter = v),
                ),
              ),
              // ── Map ──────────────────────────────────────────────
              Expanded(
                child: Stack(
                  children: [
                    FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        initialCenter: _effectiveCenter,
                        initialZoom: 15.0,
                        onTap: (_, __) => setState(() => selectedPoint = null),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.aciyls_responder_app',
                        ),
                        MarkerLayer(
                          markers: [
                            // SOS markers
                            ...filteredSos.map((p) => Marker(
                              point: LatLng(p['lat'], p['lng']),
                              width: 40, height: 40,
                              child: SOSPin(
                                x: 0, y: 0,
                                urgency: p['urgency'],
                                onTap: () => setState(() => selectedPoint = p),
                              ),
                            )),
                            // Facility markers
                            ...facilities.map((f) => Marker(
                              point: LatLng(f['lat'], f['lng']),
                              width: 120, height: 60,
                              child: FacilityMarker(type: f['type'], label: f['label'], x: 0, y: 0),
                            )),
                            // ── Blue "You" dot at real GPS ──────────
                            Marker(
                              point: _effectiveCenter,
                              width: 44, height: 44,
                              child: AnimatedBuilder(
                                animation: _pulseAnim,
                                builder: (_, __) => Transform.scale(
                                  scale: _pulseAnim.value,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      shape: BoxShape.circle,
                                      border: Border.all(width: 3, color: Colors.white),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.blue.withValues(alpha: 0.45),
                                          blurRadius: 12,
                                          spreadRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(Icons.person, color: Colors.white, size: 22),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Loading overlay while fetching GPS
                    if (_locating)
                      Container(
                        color: Colors.black26,
                        child: const Center(
                          child: Card(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(width: 16),
                                  Text('Locating you…'),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ]),
            // Legend
            Positioned(
              top: 148, right: 8,
              child: const LegendCard(),
            ),
            // SOS popup
            if (selectedPoint != null)
              Positioned(
                bottom: 10, left: 8, right: 8,
                child: SOSDetailsCard(
                  name: selectedPoint!['name'],
                  type: selectedPoint!['type'],
                  urgency: selectedPoint!['urgency'],
                  distance: selectedPoint!['distance'],
                  onClose: () => setState(() => selectedPoint = null),
                  onViewDetails: () {},
                  onNavigate: () {},
                ),
              ),
          ],
        ),
      ),
    );
  }
}
