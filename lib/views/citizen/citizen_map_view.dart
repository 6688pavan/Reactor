import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../../services/language_service.dart';

class CitizenMapView extends StatefulWidget {
  const CitizenMapView({Key? key}) : super(key: key);
  @override
  State<CitizenMapView> createState() => _CitizenMapViewState();
}

class _CitizenMapViewState extends State<CitizenMapView> with TickerProviderStateMixin {
  bool showLayers = false;
  Map<String, bool> layers = {
    'Rainfall': true,
    'Drainage': false,
    'River Overflow': true,
    'Reports': true,
  };

  // Location state
  LatLng? _myLocation;
  bool _locating = true;
  String? _locationError;

  // Fallback center (Ho Chi Minh City)
  static const LatLng _fallback = LatLng(10.7769, 106.7009);

  final MapController _mapController = MapController();

  // Pulse animation for blue dot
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
    _pulseAnim = Tween<double>(begin: 0.8, end: 1.25).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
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
          _locationError = 'Location access denied permanently.';
          _locating = false;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Location permission denied. Showing approximate area.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }
      if (permission == LocationPermission.denied) {
        setState(() {
          _locationError = 'Location access denied.';
          _locating = false;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      final loc = LatLng(pos.latitude, pos.longitude);
      setState(() {
        _myLocation = loc;
        _locating = false;
      });

      await Future.delayed(const Duration(milliseconds: 300));
      if (mounted) {
        _mapController.move(loc, 15.0);
      }
    } catch (e) {
      setState(() {
        _locationError = 'Could not determine location.';
        _locating = false;
      });
    }
  }

  LatLng get _effectiveCenter => _myLocation ?? _fallback;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            // ── Header ──────────────────────────────────────────────
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(6, 18, 6, 11),
              child: Column(
                children: [
                  Row(
                    children: [
                      BackButton(color: Colors.grey.shade700),
                      const SizedBox(width: 5),
                      Text(
                        LanguageService().tr('flood_forecast_map'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                      ),
                      const Spacer(),
                      if (_locating)
                        const SizedBox(
                          width: 20, height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.layers, color: Colors.blue),
                        onPressed: () => setState(() => showLayers = !showLayers),
                      ),
                      // Recenter to my location
                      IconButton(
                        icon: const Icon(Icons.my_location, color: Colors.blue),
                        onPressed: () => _mapController.move(_effectiveCenter, 15.0),
                        tooltip: 'My Location',
                      ),
                    ],
                  ),
                  // Coordinates chip
                  if (_myLocation != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on, color: Colors.blue, size: 13),
                                const SizedBox(width: 4),
                                Text(
                                  '${_myLocation!.latitude.toStringAsFixed(4)}°, ${_myLocation!.longitude.toStringAsFixed(4)}°',
                                  style: TextStyle(
                                    color: Colors.blue.shade800,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (_locationError != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4, left: 12),
                      child: Row(
                        children: [
                          const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 14),
                          const SizedBox(width: 4),
                          Text(_locationError!, style: const TextStyle(color: Colors.orange, fontSize: 11)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            // ── Map using flutter_map (real tiles) ───────────────────
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: _effectiveCenter,
                      initialZoom: 15.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.aciyls_responder_app',
                      ),
                      // Flood zone overlays as polygon/circle layers
                      if (layers['Rainfall'] == true)
                        CircleLayer(circles: [
                          CircleMarker(
                            point: LatLng(
                              _effectiveCenter.latitude + 0.002,
                              _effectiveCenter.longitude - 0.002,
                            ),
                            radius: 180,
                            useRadiusInMeter: true,
                            color: Colors.red.withValues(alpha: 0.25),
                            borderColor: Colors.red,
                            borderStrokeWidth: 1.5,
                          ),
                        ]),
                      if (layers['River Overflow'] == true)
                        CircleLayer(circles: [
                          CircleMarker(
                            point: LatLng(
                              _effectiveCenter.latitude - 0.003,
                              _effectiveCenter.longitude + 0.003,
                            ),
                            radius: 220,
                            useRadiusInMeter: true,
                            color: Colors.orange.withValues(alpha: 0.22),
                            borderColor: Colors.orange,
                            borderStrokeWidth: 1.5,
                          ),
                        ]),
                      if (layers['Reports'] == true)
                        MarkerLayer(markers: [
                          _buildReportMarker(
                            LatLng(_effectiveCenter.latitude + 0.001, _effectiveCenter.longitude - 0.001),
                            Colors.red, 'Water 4ft',
                          ),
                          _buildReportMarker(
                            LatLng(_effectiveCenter.latitude - 0.002, _effectiveCenter.longitude + 0.002),
                            Colors.orange, 'Blocked Rd',
                          ),
                        ]),
                      // ── Blue "You" dot at real GPS ────────────────
                      MarkerLayer(markers: [
                        Marker(
                          point: _effectiveCenter,
                          width: 48,
                          height: 48,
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
                                      color: Colors.blue.withValues(alpha: 0.5),
                                      blurRadius: 14,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.person, color: Colors.white, size: 24),
                              ),
                            ),
                          ),
                        ),
                      ]),
                    ],
                  ),

                  // Legend overlay
                  Positioned(
                    top: 12, left: 12,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(LanguageService().tr('flood_severity'),
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                            _legendRow(Colors.red,    LanguageService().tr('high_risk')),
                            _legendRow(Colors.orange, LanguageService().tr('moderate_risk')),
                            _legendRow(Colors.blue,   'You'),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Report FAB
                  Positioned(
                    bottom: 24, right: 16,
                    child: FloatingActionButton(
                      heroTag: "map_add",
                      shape: const CircleBorder(),
                      backgroundColor: Colors.blue,
                      onPressed: () {},
                      child: const Icon(Icons.add),
                    ),
                  ),

                  // Layers panel
                  if (showLayers)
                    Positioned(
                      top: 12, right: 12,
                      child: Material(
                        color: Colors.transparent,
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LanguageService().tr('map_layers'),
                                    style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 11),
                                ...layers.keys.map((l) => Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LanguageService().tr(l.toLowerCase().replaceAll(' ', '_')),
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                    Checkbox(
                                      value: layers[l] == true,
                                      onChanged: (v) => setState(() => layers[l] = v ?? false),
                                    ),
                                  ],
                                )),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: () => setState(() => showLayers = false),
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Loading overlay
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
          ],
        ),
      ],
    );
  }

  Marker _buildReportMarker(LatLng point, Color color, String label) {
    return Marker(
      point: point,
      width: 70,
      height: 55,
      child: Column(children: [
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(17),
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.warning, color: Colors.white, size: 18),
        ),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _legendRow(Color color, String label) {
    return Row(children: [
      Container(
        width: 12, height: 12,
        margin: const EdgeInsets.only(top: 3, right: 4),
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      Text(label, style: const TextStyle(fontSize: 11)),
    ]);
  }
}
