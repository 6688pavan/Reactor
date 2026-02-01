import 'package:flutter/material.dart';

class CitizenAlertsView extends StatefulWidget {
  const CitizenAlertsView({Key? key}) : super(key: key);
  @override
  State<CitizenAlertsView> createState() => _CitizenAlertsViewState();
}

class _CitizenAlertsViewState extends State<CitizenAlertsView> {
  String? filterSeverity;
  bool showFilter = false;

  // Simulated alerts
  final List<Map<String, dynamic>> alerts = [
    {
      'title': 'Flash Flood Warning',
      'description': 'Severe flooding expected in Riverside District. Immediate evacuation recommended.',
      'severity': 'critical',
      'type': 'Flood Warning',
      'location': 'Riverside District',
      'time': '5 min ago',
      'verified': true,
    },
    {
      'title': 'Emergency Shelter Opened',
      'description': 'Community Center now accepting evacuees. Food and medical aid available.',
      'severity': 'high',
      'type': 'Shelter',
      'location': 'Downtown Community Center',
      'time': '15 min ago',
      'verified': true,
    },
    {
      'title': 'Road Closure',
      'description': 'Main Street bridge closed due to rising water levels. Use alternate routes.',
      'severity': 'medium',
      'type': 'Road Closure',
      'location': 'Main Street Bridge',
      'time': '32 min ago',
      'verified': true,
    },
    {
      'title': 'Heavy Rainfall Alert',
      'description': 'Moderate to heavy rainfall expected in next 6-12 hours. Stay alert.',
      'severity': 'medium',
      'type': 'Weather',
      'location': 'Citywide',
      'time': '1 hour ago',
      'verified': true,
    },
    {
      'title': 'Water Level Rising',
      'description': 'River water level at 12 feet and rising. Monitor updates closely.',
      'severity': 'high',
      'type': 'River Alert',
      'location': 'East River',
      'time': '2 hours ago',
      'verified': true,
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

  @override
  Widget build(BuildContext context) {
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
                  const Text('Alerts & Warnings', style: TextStyle(color:Colors.white,fontWeight:FontWeight.bold, fontSize:17)),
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
                        _filterBtn('All Alerts', null, Colors.blue),
                        _filterBtn('Critical', 'critical', Colors.red),
                        _filterBtn('High', 'high', Colors.orange),
                        _filterBtn('Medium', 'medium', Colors.yellow.shade800),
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
                  return Card(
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
                                    Text(a['type'], style: const TextStyle(fontSize:12, color:Colors.grey)),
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
                                Row(children:[Icon(Icons.place,size:14,color:Colors.grey),const SizedBox(width:3),Text(a['location'], style:const TextStyle(fontSize:12, color:Colors.grey))]),
                                Row(children:[Icon(Icons.access_time,size:14,color:Colors.grey),const SizedBox(width:3),Text(a['time'], style:const TextStyle(fontSize:12, color:Colors.grey))]),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        // Floating + button
        Positioned(
          bottom: 24, right: 16,
          child: FloatingActionButton(
            heroTag: "alerts_add",
            backgroundColor: Colors.orange,
            shape: const CircleBorder(),
            onPressed: () {},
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
