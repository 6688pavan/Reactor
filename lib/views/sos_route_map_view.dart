import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opened by the reactor when they tap "View on Map" inside an SOS alert bubble.
/// Shows a route line from the reactor's current GPS position to the citizen.
class SOSRouteMapView extends StatefulWidget {
  final double citizenLat;
  final double citizenLng;
  final String? citizenName;
  final String? need;

  const SOSRouteMapView({
    Key? key,
    required this.citizenLat,
    required this.citizenLng,
    this.citizenName,
    this.need,
  }) : super(key: key);

  @override
  State<SOSRouteMapView> createState() => _SOSRouteMapViewState();
}

class _SOSRouteMapViewState extends State<SOSRouteMapView>
    with TickerProviderStateMixin {
  final MapController _mapController = MapController();

  LatLng? _reactorPos;
  bool _locating = true;
  String? _error;

  // Pulse for reactor "you" dot
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.7, end: 1.3).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _fetchLocation();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    try {
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.deniedForever ||
          perm == LocationPermission.denied) {
        setState(() {
          _error = 'Location permission denied.';
          _locating = false;
        });
        return;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings:
            const LocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;
      final loc = LatLng(pos.latitude, pos.longitude);
      setState(() {
        _reactorPos = loc;
        _locating = false;
      });
      await Future.delayed(const Duration(milliseconds: 200));
      if (mounted) {
        // Fit both points in view
        _mapController.move(_midpoint(loc, _citizenLL), _zoom(loc, _citizenLL));
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not get location.';
        _locating = false;
      });
    }
  }

  LatLng get _citizenLL =>
      LatLng(widget.citizenLat, widget.citizenLng);

  /// Midpoint between two LatLng for initial map centre.
  LatLng _midpoint(LatLng a, LatLng b) =>
      LatLng((a.latitude + b.latitude) / 2, (a.longitude + b.longitude) / 2);

  /// Rough zoom so both markers are visible.
  double _zoom(LatLng a, LatLng b) {
    final dLat = (a.latitude - b.latitude).abs();
    final dLng = (a.longitude - b.longitude).abs();
    final maxDelta = max(dLat, dLng);
    if (maxDelta < 0.005) return 16.0;
    if (maxDelta < 0.02) return 14.0;
    if (maxDelta < 0.1) return 12.0;
    return 10.0;
  }

  /// Great-circle distance in km.
  double _distKm(LatLng a, LatLng b) {
    const r = 6371.0;
    final dLat = _deg2rad(b.latitude - a.latitude);
    final dLng = _deg2rad(b.longitude - a.longitude);
    final sinDLat = sin(dLat / 2);
    final sinDLng = sin(dLng / 2);
    final h = sinDLat * sinDLat +
        cos(_deg2rad(a.latitude)) *
            cos(_deg2rad(b.latitude)) *
            sinDLng *
            sinDLng;
    return 2 * r * asin(sqrt(h));
  }

  double _deg2rad(double d) => d * pi / 180;

  Future<void> _openNativeMaps() async {
    final lat = widget.citizenLat;
    final lng = widget.citizenLng;
    final label = Uri.encodeComponent(
        widget.citizenName != null ? 'SOS — ${widget.citizenName}' : 'SOS Location');

    // Try Google Maps first, fall back to geo: URI
    final gmUri =
        Uri.parse('https://www.google.com/maps/dir/?api=1&destination=$lat,$lng');
    final geoUri = Uri.parse('geo:$lat,$lng?q=$lat,$lng($label)');

    if (await canLaunchUrl(gmUri)) {
      await launchUrl(gmUri, mode: LaunchMode.externalApplication);
    } else if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final citizen = _citizenLL;
    final reactor = _reactorPos;
    final centre = reactor != null ? _midpoint(reactor, citizen) : citizen;
    final distText = reactor != null
        ? '${_distKm(reactor, citizen).toStringAsFixed(2)} km away'
        : '—';

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // ── Header ─────────────────────────────────
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [Color(0xFFD50000), Color(0xFFFF5722)]),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(6, 18, 16, 14),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const Icon(Icons.sos, color: Colors.white, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.citizenName != null
                                  ? 'SOS — ${widget.citizenName}'
                                  : 'SOS Location',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            if (widget.need != null)
                              Text(
                                'Needs: ${widget.need}',
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                          ],
                        ),
                      ),
                      // Distance chip
                      if (reactor != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            distText,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),

                // ── Map ────────────────────────────────────
                Expanded(
                  child: Stack(
                    children: [
                      FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: centre,
                          initialZoom: 14.0,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                                'com.example.aciyls_responder_app',
                          ),

                          // Route polyline (straight line)
                          if (reactor != null)
                            PolylineLayer(
                              polylines: [
                                Polyline(
                                  points: [reactor, citizen],
                                  color: Colors.red.shade700,
                                  strokeWidth: 4,
                                  pattern: StrokePattern.dashed(
                                      segments: [12, 8]),
                                ),
                              ],
                            ),

                          MarkerLayer(
                            markers: [
                              // Citizen SOS pin (red)
                              Marker(
                                point: citizen,
                                width: 52,
                                height: 52,
                                child: Column(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade700,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            width: 3, color: Colors.white),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.red
                                                .withValues(alpha: 0.5),
                                            blurRadius: 12,
                                            spreadRadius: 3,
                                          )
                                        ],
                                      ),
                                      child: const Icon(Icons.sos,
                                          color: Colors.white, size: 18),
                                    ),
                                    const SizedBox(height: 2),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade700,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text('SOS',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                              ),

                              // Reactor "You" dot (blue pulse)
                              if (reactor != null)
                                Marker(
                                  point: reactor,
                                  width: 44,
                                  height: 44,
                                  child: AnimatedBuilder(
                                    animation: _pulseAnim,
                                    builder: (_, __) => Transform.scale(
                                      scale: _pulseAnim.value,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.blue,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              width: 3, color: Colors.white),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.blue
                                                  .withValues(alpha: 0.45),
                                              blurRadius: 12,
                                              spreadRadius: 4,
                                            ),
                                          ],
                                        ),
                                        child: const Icon(Icons.person,
                                            color: Colors.white, size: 22),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),

                      // Loading overlay
                      if (_locating)
                        Container(
                          color: Colors.black26,
                          child: const Center(
                            child: Card(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 16),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircularProgressIndicator(),
                                    SizedBox(width: 16),
                                    Text('Getting your location…'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                      // Error banner
                      if (_error != null)
                        Positioned(
                          top: 8,
                          left: 12,
                          right: 12,
                          child: Card(
                            color: Colors.orange.shade100,
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(_error!,
                                  style: TextStyle(
                                      color: Colors.orange.shade900)),
                            ),
                          ),
                        ),

                      // Re-centre button
                      Positioned(
                        top: 12,
                        right: 12,
                        child: FloatingActionButton.small(
                          heroTag: 'sos_recenter',
                          backgroundColor: Colors.white,
                          onPressed: () {
                            if (reactor != null) {
                              _mapController.move(
                                  _midpoint(reactor, citizen),
                                  _zoom(reactor, citizen));
                            } else {
                              _mapController.move(citizen, 15.0);
                            }
                          },
                          child: const Icon(Icons.fit_screen,
                              color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ── Bottom action sheet ─────────────────────────────────────────
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 14),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag handle
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.red, size: 20),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${widget.citizenLat.toStringAsFixed(5)}, '
                                '${widget.citizenLng.toStringAsFixed(5)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                              Text(distText,
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade700,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _openNativeMaps,
                        icon: const Icon(Icons.navigation, color: Colors.white),
                        label: const Text(
                          'Navigate with Maps',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
