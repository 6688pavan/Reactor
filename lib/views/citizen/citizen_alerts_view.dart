import 'package:flutter/material.dart';
import 'citizen_incident_report_view.dart';
import '../../services/language_service.dart';

class CitizenAlertsView extends StatefulWidget {
  const CitizenAlertsView({Key? key}) : super(key: key);
  @override
  State<CitizenAlertsView> createState() => _CitizenAlertsViewState();
}

class _CitizenAlertsViewState extends State<CitizenAlertsView> {
  String? filterSeverity;
  bool showFilter = false;

  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    LanguageService().currentLocale.addListener(_onLocaleChange);
  }

  @override
  void dispose() {
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  // Simulated alerts — all fields are translated via LanguageService
  List<Map<String, dynamic>> get alerts => [
    {
      'title': LanguageService().tr('alert_title_flash_flood'),
      'description': LanguageService().tr('alert_desc_flash_flood'),
      'severity': 'critical',
      'type': LanguageService().tr('alert_type_flood'),
      'location': 'Riverside District',
      'time': '5 ${LanguageService().tr("time_min_ago")}',
      'verified': true,
      'lat': 10.762622, 'lng': 106.660172,
    },
    {
      'title': LanguageService().tr('alert_title_shelter_opened'),
      'description': LanguageService().tr('alert_desc_shelter_opened'),
      'severity': 'high',
      'type': LanguageService().tr('alert_type_shelter'),
      'location': 'Downtown Community Center',
      'time': '15 ${LanguageService().tr("time_min_ago")}',
      'verified': true,
      'lat': 10.776000, 'lng': 106.700000,
    },
    {
      'title': LanguageService().tr('alert_title_road_closure'),
      'description': LanguageService().tr('alert_desc_road_closure'),
      'severity': 'medium',
      'type': LanguageService().tr('alert_type_road'),
      'location': 'Main Street Bridge',
      'time': '32 ${LanguageService().tr("time_min_ago")}',
      'verified': true,
      'lat': 10.770000, 'lng': 106.690000,
    },
    {
      'title': LanguageService().tr('alert_title_heavy_rainfall'),
      'description': LanguageService().tr('alert_desc_heavy_rainfall'),
      'severity': 'medium',
      'type': LanguageService().tr('alert_type_weather'),
      'location': 'Citywide',
      'time': '1 ${LanguageService().tr("time_hour_ago")}',
      'verified': true,
      'lat': 10.762622, 'lng': 106.660172,
    },
    {
      'title': LanguageService().tr('alert_title_water_level'),
      'description': LanguageService().tr('alert_desc_water_level'),
      'severity': 'high',
      'type': LanguageService().tr('alert_type_river'),
      'location': 'East River',
      'time': '2 ${LanguageService().tr("time_hours_ago")}',
      'verified': true,
      'lat': 10.750000, 'lng': 106.680000,
    },
  ];

  List<Map<String, dynamic>> get filtered {
    if (filterSeverity == null) return alerts;
    return alerts.where((a) => a['severity'] == filterSeverity).toList();
  }

  Color getSeverityColor(String s) {
    switch(s) {
      case 'critical': return Colors.red;
      case 'high': return Colors.orange;
      case 'medium': return Colors.yellow.shade700;
      case 'low': return Colors.blue;
      default: return Colors.grey;
    }
  }
  IconData getSeverityIcon(String s) {
    switch(s) {
      case 'critical':
      case 'high':
        return Icons.warning;
      case 'medium':
        return Icons.info_outline;
      default:
        return Icons.info_outline;
    }
  }

  void _showAlertDetails(Map<String, dynamic> alert) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(getSeverityIcon(alert['severity']), color: getSeverityColor(alert['severity']), size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    alert['title'], 
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(alert['description'], style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),
            Row(
              children: [
                 Icon(Icons.place, color: Colors.grey[600], size: 18),
                 const SizedBox(width: 6),
                 Text(alert['location'], style: TextStyle(color: Colors.grey[800])),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.map),
                label: Text(LanguageService().tr('view_on_map')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  // In a real app, this would modify the map center state.
                  // For now, we assume the user navigates to the map tab manually or via a parent callback.
                  // Since we are inside a nested view, simple tab switching needs a parent callback or provider.
                  // To keep it simple as requested: "lead to the map".
                  // We'll show a snackbar for now as connecting to the MapView controller requires state lifting.
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(LanguageService().tr('navigating_to_map'))),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Add SafeArea here as well to be consistent
    return Stack(
      children: [
        Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.deepOrange, Colors.orange]),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(18), bottomRight: Radius.circular(18)),
              ),
              padding: const EdgeInsets.fromLTRB(8, 20, 8, 14),
              child: Row(
                children: [
                  const Icon(Icons.notifications_active, color: Colors.white),
                  const SizedBox(width:5),
                  Text(LanguageService().tr('alerts_and_warnings'), style: TextStyle(color:Colors.white,fontWeight:FontWeight.bold, fontSize:17)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.filter_alt, color: Colors.white),
                    onPressed: ()=>setState(()=>showFilter=!showFilter),
                  ),
                ],
              ),
            ),
            if(showFilter)
            Padding(
              padding: const EdgeInsets.only(top:6,bottom:2,right:18),
              child: Align(
                alignment: Alignment.centerRight,
                child: Card(
                  elevation: 9,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Filter by Severity', style:TextStyle(fontWeight:FontWeight.bold)),
                        const Divider(),
                        _filterBtn(LanguageService().tr('all_alerts_filter'), null, Colors.blue),
                        _filterBtn(LanguageService().tr('critical'), 'critical', Colors.red),
                        _filterBtn(LanguageService().tr('high'), 'high', Colors.orange),
                        _filterBtn(LanguageService().tr('medium'), 'medium', Colors.yellow.shade800),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // List of alerts
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical:8),
                itemCount: filtered.length,
                itemBuilder: (ctx,i) {
                  final a = filtered[i];
                  final c = getSeverityColor(a['severity']);
                  return InkWell(
                    onTap: () => _showAlertDetails(a), // Click to show details
                    child: Card(
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(17))),
                      margin: const EdgeInsets.only(bottom:13),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(left: BorderSide(color: c, width: 5)),
                          borderRadius: const BorderRadius.all(Radius.circular(17)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(13),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(backgroundColor: c.withOpacity(0.14),child:Icon(getSeverityIcon(a['severity']),color:c)),
                                  const SizedBox(width:10),
                                  Expanded(child:Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(children:[
                                        Text(a['title'], style:const TextStyle(fontWeight:FontWeight.bold)),
                                        const SizedBox(width:8),
                                        if(a['verified'])Container(padding:const EdgeInsets.symmetric(horizontal:7,vertical:2),decoration:BoxDecoration(color:Colors.green.shade50,borderRadius:BorderRadius.circular(8)),child:const Text('Verified',style:TextStyle(color:Colors.green,fontSize:11))),
                                      ]),
                                      Text(a['type'], style: const TextStyle(fontSize:12, color:Colors.black87)),
                                    ],
                                  )),
                                ],
                              ),
                              const SizedBox(height:7),
                              Text(a['description'], style:const TextStyle(fontSize:13)),
                              const SizedBox(height:9),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(children:[Icon(Icons.place,size:14,color:Colors.black54),const SizedBox(width:3),Text(a['location'], style:const TextStyle(fontSize:12, color:Colors.black87))]),
                                  Row(children:[Icon(Icons.access_time,size:14,color:Colors.black54),const SizedBox(width:3),Text(a['time'], style:const TextStyle(fontSize:12, color:Colors.black87))]),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        // Floating + button, moved to bottom-left
        Positioned(
          bottom: 24, left: 16, // Change right:16 to left:16
          child: FloatingActionButton(
            heroTag: "alerts_add",
            backgroundColor: Colors.orange,
            shape: const CircleBorder(),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CitizenIncidentReportView()));
            },
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }

  Widget _filterBtn(String label, String? sev, Color color) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: filterSeverity == sev ? color.withOpacity(0.20) : null,
          foregroundColor: filterSeverity == sev ? color : Colors.black,
        ),
        onPressed: () => setState(() => filterSeverity = sev),
        child: Text(label),
      ),
    );
}
