import 'package:flutter/material.dart';
import '../widgets/mission_status_stepper.dart';
import '../widgets/media_thumbnail.dart';

class VictimDetailsView extends StatefulWidget {
  const VictimDetailsView({Key? key}) : super(key: key);
  @override
  State<VictimDetailsView> createState() => _VictimDetailsViewState();
}

class _VictimDetailsViewState extends State<VictimDetailsView> {
  String currentStatus = 'assigned';
  final victim = {
    'victimName': 'Sarah Johnson',
    'needType': 'Medical',
    'urgency': 'High',
    'distance': '0.5 km',
    'time': '5 min ago',
    'address': '123 Flood Zone St, District 5',
  };
  final media = [
    {'url':'https://images.unsplash.com/photo-1547683905-f686c993aae5?w=400','isVideo':false},
    {'url':'https://images.unsplash.com/photo-1547683905-34714e0bf940?w=400','isVideo':false},
    {'url':'','isVideo':true},
  ];

  @override
  Widget build(BuildContext context) {
    int statusIdx = ['assigned','en-route','helping','completed'].indexOf(currentStatus);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              ),
              padding: const EdgeInsets.fromLTRB(10,15,10,13),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.arrow_back, color:Colors.white),
                    onPressed: (){ Navigator.pop(context); }),
                  const SizedBox(width: 6),
                  const Text('Victim Details', style: TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:18)),
                  const Spacer(),
                  Text('#101', style:TextStyle(color:Colors.blue[100], fontSize:14)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Mission status stepper
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:8, vertical:8),
              child: MissionStatusStepper(status: currentStatus),
            ),
            // Victim info card
            Card(
              margin: const EdgeInsets.only(top:13,bottom:7),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children:[
                        Text(victim['victimName'], style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16)),
                        const SizedBox(width:8),
                        Chip(label:Text(victim['needType'])),
                        const SizedBox(width:8),
                        Chip(label:Text('${victim['urgency']} Priority'),backgroundColor:Colors.red.shade200),
                      ],
                    ),
                    const SizedBox(height:8),
                    Row(
                      children:[
                        const Icon(Icons.location_on, size:15, color:Colors.blueGrey),
                        Text(victim['distance'], style: const TextStyle(fontSize:13)),
                        const SizedBox(width:13),
                        const Icon(Icons.access_time, size:15, color:Colors.blueGrey),
                        Text(victim['time'], style: const TextStyle(fontSize:13)),
                      ],
                    ),
                    const SizedBox(height:8),
                    Row(children:[const Icon(Icons.home, size:15, color:Colors.teal), Text(victim['address'], style: const TextStyle(fontSize:13))]),
                  ],
                ),
              ),
            ),
            // Contacts row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(icon:const Icon(Icons.phone),label:const Text('Call'),onPressed:(){}),
                OutlinedButton.icon(icon:const Icon(Icons.message),label:const Text('Message'),onPressed:(){}),
              ],
            ),
            // Map preview card
            Card(
              margin: const EdgeInsets.symmetric(vertical:11),
              child: Column(
                children: [
                  Container(
                    height:110,
                    width:double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors:[Colors.blue.shade50,Colors.green.shade50,Colors.blue.shade100]),
                      borderRadius: const BorderRadius.only(topLeft:Radius.circular(10),topRight:Radius.circular(10)),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left:30, bottom: 14,
                          child: Container(width:28, height:28, decoration:BoxDecoration(color:Colors.green,shape:BoxShape.circle),child:const Icon(Icons.navigation,color:Colors.white)),
                        ),
                        Positioned(
                          right:30, top: 17,
                          child: Container(width:28, height:28, decoration:BoxDecoration(color:Colors.red,shape:BoxShape.circle),child:const Icon(Icons.location_pin,color:Colors.white)),
                        ),
                        // Route line, simple diagonal
                        Positioned(
                          left:52, bottom:28, right:52, top:30,
                          child: IgnorePointer(child:CustomPaint(
                              painter:_FakeRoutePath(),
                          )),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical:7,horizontal:10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:const [
                            Text('Estimated Time', style: TextStyle(fontSize:12, color:Colors.grey)),
                            Text('~8 minutes')
                          ],
                        ),
                        ElevatedButton.icon(onPressed:(){}, icon:const Icon(Icons.navigation), label:const Text('Start Navigation')),
                      ],
                    ),
                  )
                ],
              ),
            ),
            // Media attachments
            Card(
              margin: const EdgeInsets.only(bottom:13),
              child: Padding(
                padding: const EdgeInsets.all(13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Submitted Media', style: TextStyle(fontWeight: FontWeight.bold, fontSize:15)),
                    const SizedBox(height:7),
                    Row(
                      children: [ for(final m in media)
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: MediaThumbnail(url:m['url'], isVideo:m['isVideo']),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // AI Recommendation if 'helping'
            if(currentStatus=='helping')
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(backgroundColor:Colors.blue,child:const Icon(Icons.lightbulb,color:Colors.white)),
                          const SizedBox(width:12),
                          const Text('AI Recommendation', style:TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text('After completing this mission, there\'s another victim nearby who needs food assistance.'),
                      const SizedBox(height: 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children:const [
                          Text('Robert Taylor (0.3 km away)',style:TextStyle(fontWeight: FontWeight.bold)),
                          OutlinedButton(child:Text('View Details'),onPressed:null),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            // Action Buttons
            const SizedBox(height:11),
            if(currentStatus!='completed') ...[
              if(currentStatus=='assigned')
                ElevatedButton(onPressed:()=>setState(()=>currentStatus='en-route'), child:const Text('Mark as En Route'), style:ElevatedButton.styleFrom(primary:Colors.blue,minimumSize:const Size.fromHeight(43))),
              if(currentStatus=='en-route')
                ElevatedButton(onPressed:()=>setState(()=>currentStatus='helping'), child:const Text('Mark as Helping'), style:ElevatedButton.styleFrom(primary:Colors.deepOrange,minimumSize:const Size.fromHeight(43))),
              if(currentStatus=='helping')
                ElevatedButton.icon(onPressed:()=>setState(()=>currentStatus='completed'), icon:const Icon(Icons.check_circle), label:const Text('Mark as Completed'), style:ElevatedButton.styleFrom(primary:Colors.green,minimumSize:const Size.fromHeight(43))),
              OutlinedButton(onPressed: () {}, child: const Text('Report Issue'), style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(43))),
            ] else ...[
              Column(children: [
                const SizedBox(height:15),
                Icon(Icons.verified, color:Colors.green,size:46),
                const Text('Mission Completed!', style:TextStyle(fontSize:18,fontWeight:FontWeight.bold,color:Colors.green)),
                const Text('Great job helping Sarah Johnson'),
              ]),
            ],
            const SizedBox(height:22),
          ],
        ),
      ),
    );
  }
}

class _FakeRoutePath extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeDashArray = [8,4];
    // Flutter mod does not have strokeDashArray, so we ignore dashes
    canvas.drawLine(Offset(0, size.height), Offset(size.width, 0), paint);
  }
  @override bool shouldRepaint(_FakeRoutePath old) => false;
}
