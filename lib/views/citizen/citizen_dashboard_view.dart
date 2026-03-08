import 'package:flutter/material.dart';
import 'citizen_sos_chat_view.dart';
import '../settings_view.dart';
import '../../services/language_service.dart';

class CitizenDashboardView extends StatefulWidget {
  final Function(int) onNavigate;
  final VoidCallback? onSwitchRole;
  const CitizenDashboardView({Key? key, required this.onNavigate, this.onSwitchRole}) : super(key: key);

  @override
  State<CitizenDashboardView> createState() => _CitizenDashboardViewState();
}

class _CitizenDashboardViewState extends State<CitizenDashboardView> {
  bool isSafe = true;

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

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.only(bottom: 90),
          children: [
            // Top: Flood level gradient bar
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
              ),
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        Icon(Icons.warning_amber_rounded, color: Colors.white),
                        SizedBox(width:5),
                        Text(LanguageService().tr('flood_alert'), style:const TextStyle(color:Colors.white, fontWeight:FontWeight.bold)),
                      ]),
                      Container(padding:const EdgeInsets.symmetric(horizontal:15,vertical:5), decoration:BoxDecoration(color:Colors.white24,borderRadius:BorderRadius.circular(15)),child:Text(LanguageService().tr('moderate'),style:const TextStyle(color:Colors.white,fontSize:13))),
                    ],
                  ),
                  const SizedBox(height: 9),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(value:0.6,backgroundColor:Colors.white24,minHeight:6, color:Colors.white),
                  ),
                  const SizedBox(height: 30), // Extra space for the weather card overlap
                ],
              ),
            ),
            // Weather Card (overlapping)
            Transform.translate(
              offset: const Offset(0, -35),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal:18),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(18), boxShadow:[const BoxShadow(blurRadius:12,color:Colors.black12)]),
                child: Row(
                  children: [
                    Icon(Icons.cloud, color:Colors.blue[700],size:45),
                    const SizedBox(width:12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(LanguageService().tr('heavy_rain'), style:const TextStyle(fontWeight:FontWeight.bold)),
                        Text(LanguageService().tr('next_hours'), style:const TextStyle(fontSize:13, color:Colors.black87)),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('28°C', style:TextStyle(fontWeight:FontWeight.bold, fontSize:20)),
                        Row(children:[Icon(Icons.air, size:17, color:Colors.blue[200]), const SizedBox(width:3), const Text('15 km/h', style:TextStyle(fontSize:12, color:Colors.black87)),]),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Safe / Need Help Toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => isSafe = true),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSafe ? Colors.green : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: isSafe ? [BoxShadow(color: Colors.green.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 2))] : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: isSafe ? Colors.white : Colors.grey, size: 20),
                              const SizedBox(width: 8),
                              Text(LanguageService().tr('i_am_safe'), style: TextStyle(color: isSafe ? Colors.white : Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() => isSafe = false);
                          // Navigate to SOS Chat when "I Need Help" is tapped
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const CitizenSOSChatView(), fullscreenDialog: true)
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !isSafe ? Colors.red : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: !isSafe ? [BoxShadow(color: Colors.red.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 2))] : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.sos, color: !isSafe ? Colors.white : Colors.grey, size: 20),
                              const SizedBox(width: 8),
                              Text(LanguageService().tr('i_need_help'), style: TextStyle(color: !isSafe ? Colors.white : Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Welcome
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text(LanguageService().tr('welcome_citizen'), style: const TextStyle(fontWeight:FontWeight.bold, fontSize:21)),
                      const SizedBox(height:4),
                      Text(LanguageService().tr('stay_safe'), style: const TextStyle(color: Colors.black87)),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.grey),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsView(currentRole: 'citizen', onSwitchRole: widget.onSwitchRole))),
                  ),
                ],
              ),
            ),
            const SizedBox(height:15),
            // Nav cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:22),
              child: Column(
                children:[
                  _NavCard(
                    color: Colors.blue,
                    icon: Icons.map,
                    title: LanguageService().tr('flood_map'),
                    desc: LanguageService().tr('flood_map_desc'),
                    alert: '3 Alerts',
                    onTap: () => widget.onNavigate(1), // Map Tab
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.orange,
                    icon: Icons.warning_amber,
                    title: LanguageService().tr('alerts'),
                    desc: LanguageService().tr('alerts_desc'),
                    alert: 'New',
                    onTap: () => widget.onNavigate(2), // Alerts Tab
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.green,
                    icon: Icons.school,
                    title: LanguageService().tr('training'),
                    desc: LanguageService().tr('training_desc'),
                    alert: '45% Done',
                    onTap: () => widget.onNavigate(3), // Training Tab
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.purple,
                    icon: Icons.group,
                    title: LanguageService().tr('community'),
                    desc: LanguageService().tr('community_desc'),
                    alert: '15 New',
                    onTap: () => widget.onNavigate(4), // Community Tab
                  ),
                ],
              ),
            ),
            const SizedBox(height:20),
            // Quick stats
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text('Quick Stats', style:TextStyle(fontWeight:FontWeight.bold)),
                  const SizedBox(height:8),
                  Row(children:[
                    _StatCard(icon:Icons.opacity,label:LanguageService().tr('rainfall'),value:'45mm',color:Colors.blue),
                    const SizedBox(width:8),
                    _StatCard(icon:Icons.warning_amber_rounded,label:LanguageService().tr('active_alerts'),value:'3',color:Colors.orange),
                    const SizedBox(width:8),
                    _StatCard(icon:Icons.people,label:LanguageService().tr('community'),value:'284',color:Colors.green),
                  ]),
                ],
              ),
            )
          ],
        ),
      ]
    );
  }
}

class _NavCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String desc;
  final String alert;
  final VoidCallback onTap;
  
  const _NavCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.desc,
    required this.alert,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children:[
            CircleAvatar(backgroundColor:color.withOpacity(0.18),child:Icon(icon, color:color)),
            const SizedBox(width:12),
            Expanded(child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                Text(title, style:const TextStyle(fontWeight:FontWeight.bold)),
                Text(desc, style:const TextStyle(fontSize:13, color:Colors.black87)),
              ],
            )),
            const SizedBox(width:7),
            Container(
              padding: const EdgeInsets.symmetric(horizontal:9,vertical:2),
              decoration: BoxDecoration(color:color.withOpacity(0.13), borderRadius: BorderRadius.circular(9)),
              child: Text(alert,style:TextStyle(color:color,fontSize:12,fontWeight:FontWeight.bold)),
            ),
          ]
        ),
      )
    ),
  );
}

// Keeping _StatCard as is (just adding const constructor if not already there)
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.icon,required this.label,required this.value,required this.color});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      color: color.withOpacity(0.12),
      child: Padding(
        padding: const EdgeInsets.only(top:14,bottom:14),
        child: Column(children: [
          Icon(icon, color:color),
          const SizedBox(height:6),
          Text(value, style:TextStyle(color:color,fontWeight:FontWeight.bold)),
          Text(label, style:const TextStyle(fontSize:11)),
        ]),
      ),
    ),
  );
}
