import 'package:flutter/material.dart';

class LeaderboardCard extends StatelessWidget {
  final Map<String, dynamic> entry;
  const LeaderboardCard({Key? key, required this.entry}) : super(key: key);

  Color get medalColor {
    switch(entry['rank']){
      case 1: return Colors.yellow;
      case 2: return Colors.grey;
      case 3: return Colors.brown;
      default: return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCurrent = entry['isCurrentUser']==true;
    return Card(
      color: isCurrent? Colors.blue.shade50 : Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 3),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
        child: Row(
          children: [
            // Rank/Medal
            if(entry['rank']<=3) ...[
              Container(
                width:29, height:29,
                decoration:BoxDecoration(shape:BoxShape.circle, color:medalColor),
                alignment: Alignment.center,
                child: Text('#${entry['rank']}', style: const TextStyle(color:Colors.white)),
              ),
            ] else ...[
              Text('#${entry['rank']}', style: const TextStyle(color:Colors.grey)),
            ],
            const SizedBox(width: 8),
            // Avatar
            Container(
              width:37, height:37,
              decoration:BoxDecoration(color: isCurrent?Colors.blue:Colors.grey[300], shape:BoxShape.circle),
              alignment: Alignment.center,
              child: Text(entry['avatar'], style: TextStyle(color:isCurrent?Colors.white:Colors.black, fontWeight:FontWeight.bold)),
            ),
            const SizedBox(width: 10),
            // Name + Missions
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children:[
                    Text(entry['name'], style:TextStyle(fontWeight:FontWeight.bold, color:isCurrent?Colors.blue[900]:Colors.black)),
                    if(isCurrent)
                      Container(margin:const EdgeInsets.only(left:7),padding:const EdgeInsets.symmetric(horizontal:5,vertical:2),decoration:BoxDecoration(color:Colors.blue[100], borderRadius:BorderRadius.circular(9)),child:const Text('You',style:TextStyle(fontSize:10,color:Colors.blue))),
                  ]),
                  Text('${entry['missions']} missions', style: const TextStyle(fontSize: 11, color: Colors.black45)),
                ],
              ),
            ),
            // Points
            Row(children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size:19),
              Text('${entry['points']}', style: const TextStyle(color:Colors.amber, fontWeight:FontWeight.bold)),
            ]),
          ],
        ),
      ),
    );
  }
}
