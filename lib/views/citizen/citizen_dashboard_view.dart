import 'package:flutter/material.dart';

class CitizenDashboardView extends StatelessWidget {
  const CitizenDashboardView({Key? key}) : super(key: key);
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
                      Row(children: const [
                        Icon(Icons.warning_amber_rounded, color: Colors.white),
                        SizedBox(width:5),
                        Text('Flood Alert Level', style:TextStyle(color:Colors.white, fontWeight:FontWeight.bold)),
                      ]),
                      Container(padding:const EdgeInsets.symmetric(horizontal:15,vertical:5), decoration:BoxDecoration(color:Colors.white24,borderRadius:BorderRadius.circular(15)),child:const Text('Moderate',style:TextStyle(color:Colors.white,fontSize:13))),
                    ],
                  ),
                  const SizedBox(height: 9),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(value:0.6,backgroundColor:Colors.white24,minHeight:6, color:Colors.white),
                  ),
                ],
              ),
            ),
            // Weather Card (overlapping without negative margin)
            Transform.translate(
              offset: const Offset(0, -18),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal:18),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(18), boxShadow:[BoxShadow(blurRadius:12,color:Colors.black12)]),
                child: Row(
                  children: [
                    Icon(Icons.cloud, color:Colors.blue[700],size:45),
                    const SizedBox(width:12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Heavy Rain Expected', style:TextStyle(fontWeight:FontWeight.bold)),
                        Text('Next 6-12 hours', style:TextStyle(fontSize:13, color:Colors.grey)),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('28°C', style:TextStyle(fontWeight:FontWeight.bold, fontSize:20)),
                        Row(children:[Icon(Icons.air, size:17, color:Colors.blue[200]), const SizedBox(width:3), Text('15 km/h', style:TextStyle(fontSize:12, color:Colors.grey)),]),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height:18),
            // Welcome
            const Padding(
              padding: EdgeInsets.symmetric(horizontal:22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Text('Welcome, Citizen', style:TextStyle(fontWeight:FontWeight.bold, fontSize:21)),
                  SizedBox(height:4),
                  Text('Stay safe and informed', style:TextStyle(color: Colors.grey)),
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
                    title: 'Flood Forecast Map',
                    desc: 'View real-time flood zones',
                    alert: '3 Alerts',
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.orange,
                    icon: Icons.warning_amber,
                    title: 'Alerts & Warnings',
                    desc: 'Latest flood updates',
                    alert: 'New',
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.green,
                    icon: Icons.school,
                    title: 'Training & Education',
                    desc: 'Learn flood safety skills',
                    alert: '45% Done',
                  ),
                  const SizedBox(height:10),
                  _NavCard(
                    color: Colors.purple,
                    icon: Icons.group,
                    title: 'Community Hub',
                    desc: 'Connect with neighbors',
                    alert: '15 New',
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
                    _StatCard(icon:Icons.opacity,label:'Rainfall',value:'45mm',color:Colors.blue),
                    const SizedBox(width:8),
                    _StatCard(icon:Icons.warning_amber_rounded,label:'Active Alerts',value:'3',color:Colors.orange),
                    const SizedBox(width:8),
                    _StatCard(icon:Icons.people,label:'Community',value:'284',color:Colors.green),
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
  const _NavCard({required this.color,required this.icon,required this.title,required this.desc,required this.alert});
  @override
  Widget build(BuildContext context) => Card(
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
              Text(desc, style:const TextStyle(fontSize:13, color:Colors.grey)),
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
  );
}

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
