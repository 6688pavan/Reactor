import 'package:flutter/material.dart';
import '../widgets/profile_stat_card.dart';
import '../widgets/responder_type_badge.dart';
import 'citizen/citizen_nav.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key}) : super(key: key);
  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool notifications = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    final responderInfo = {
      'name': 'Alex Martinez',
      'phone': '+1 (555) 123-4567',
      'email': 'alex.martinez@example.com',
      'affiliation': 'CSR Employee',
      'skillLevel': 'Advanced',
      'responderTypes': ['Food', 'Medical', 'Shelter'],
      'operationalArea': 'District 5 & 6',
      'joinedDate': 'Jan 15, 2025',
    };
    final stats = [
      {'label':'Missions', 'value':'32', 'icon':Icons.check_circle, 'color':Colors.blue},
      {'label':'Points', 'value':'950', 'icon':Icons.emoji_events, 'color':Colors.amber},
      {'label':'Rating', 'value':'4.8', 'icon':Icons.shield, 'color':Colors.green},
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // HEADER
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16))
              ),
              padding: const EdgeInsets.fromLTRB(18,24,18,48),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: Colors.blue[800],
                        child: const Text('AM', style: TextStyle(color:Colors.white, fontSize: 32)),
                      ),
                      const SizedBox(width: 19),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(responderInfo['name'] as String, style: const TextStyle(color:Colors.white, fontWeight:FontWeight.bold, fontSize: 18)),
                          const SizedBox(height: 4),
                          Row(children: const [
                            Icon(Icons.check_circle, color:Colors.greenAccent, size:15),
                            SizedBox(width:3),
                            Text('Verified Reactor', style:TextStyle(color:Colors.white, fontSize:12)),
                          ]),
                          const SizedBox(height: 7),
                          Text('Member since ${responderInfo['joinedDate'] as String}', style: const TextStyle(color:Colors.white70, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      for(final s in stats)
                        ProfileStatCard(label: s['label'] as String, value: s['value'] as String, color: s['color'] as Color, icon: s['icon'] as IconData),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:18),
              child: Column(
                children: [
                  // Reactor Info Section
                  const SizedBox(height: -30),
                  Card(
                    margin: const EdgeInsets.only(top: -43, bottom: 19),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Reactor Information', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height:9),
                          Row(children:[const Icon(Icons.business, color:Colors.blueGrey, size:18), const SizedBox(width:6), Text(responderInfo['affiliation'] as String)]),
                          const Divider(),
                          Row(children:[const Icon(Icons.school, color:Colors.amber, size:18), const SizedBox(width:6), const Text('Skill Level: '), Text(responderInfo['skillLevel'] as String),]),
                          const Divider(),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.verified_user, color:Colors.purple, size:18),
                              const SizedBox(width:6),
                              const Text('Reactor Types: '),
                              Flexible(child: Wrap(
                                children: [for(final type in responderInfo['responderTypes'] as List<String>) ResponderTypeBadge(label:type)],
                              )),
                            ],
                          ),
                          const Divider(),
                          Row(children:[const Icon(Icons.place, color:Colors.teal, size:18), const SizedBox(width:6), const Text('Operational Area: '), Text(responderInfo['operationalArea'] as String)]),
                        ],
                      ),
                    ),
                  ),
                  // Contact Info
                  Card(
                    margin: const EdgeInsets.only(bottom: 19),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Contact Information', style:TextStyle(fontWeight:FontWeight.bold)),
                          const SizedBox(height:9),
                          Row(children:[const Icon(Icons.phone, color:Colors.blueGrey), const SizedBox(width:7), Text(responderInfo['phone'] as String)]),
                          const Divider(),
                          Row(children:[const Icon(Icons.mail_outline, color:Colors.blueGrey), const SizedBox(width:7), Text(responderInfo['email'] as String)]),
                        ],
                      ),
                    ),
                  ),
                  // Victim Mode
                  Card(
                    color: Colors.orange.shade50,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.only(bottom: 19),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CircleAvatar(backgroundColor:Colors.orange,child:Icon(Icons.warning, color:Colors.white)),
                              const SizedBox(width: 11),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Victim Mode', style: TextStyle(fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text("Activate this mode if you need assistance during a flood emergency", style: TextStyle(fontSize: 13)),
                                ],
                              )),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, textStyle: const TextStyle(fontWeight: FontWeight.bold)),
                            child: const Text("Activate Victim Mode"),
                            onPressed: () {
                              showDialog(context: context, builder: (_) => AlertDialog(
                                title: const Text("Activate Victim Mode?"),
                                content: const Text("This will temporarily switch you to the Citizen/Victim interface where you can request help. Your reactor activities will be paused. You can switch back anytime."),
                                actions: [
                                  TextButton(child:const Text("Cancel"),onPressed:()=>Navigator.pop(context)),
                                  ElevatedButton(
                                    style:ElevatedButton.styleFrom(backgroundColor:Colors.orange, foregroundColor: Colors.white), 
                                    child:const Text("Activate"), 
                                    onPressed:(){
                                      Navigator.pop(context);
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(builder: (_) => const CitizenNavBar())
                                      );
                                    }
                                  ),
                                ],
                              ));
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  // SETTINGS
                  Card(
                    margin: const EdgeInsets.only(bottom: 19),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children:[const Icon(Icons.notifications,color:Colors.blueGrey),SizedBox(width:6),const Text("Notifications")]),
                              Switch(value:notifications, onChanged: (v)=>setState(()=>notifications=v)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children:[const Icon(Icons.dark_mode,color:Colors.blueGrey),SizedBox(width:6),const Text("Dark Mode")]),
                              Switch(value:darkMode, onChanged: (v)=>setState(()=>darkMode=v)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children:[const Icon(Icons.language,color:Colors.blueGrey),SizedBox(width:6),const Text("Language")]),
                              OutlinedButton(onPressed: (){}, child: const Text("English (US)")),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // LOGOUT
                  OutlinedButton.icon(
                    icon: const Icon(Icons.logout, color:Colors.red),
                    label: const Text("Logout", style:TextStyle(color:Colors.red)),
                    onPressed: (){},
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: BorderSide(color:Colors.red.shade100)),
                  ),
                  const SizedBox(height:18),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
