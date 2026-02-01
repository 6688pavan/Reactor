import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final Map<String,dynamic> msg;
  const ChatBubble({Key? key, required this.msg}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isAI = msg['type']=='ai';
    final isPinned = msg['isPinned']==true;
    final avatarColor = isAI? Colors.purple : Colors.blueGrey;
    return Container(
      margin: EdgeInsets.symmetric(vertical: isPinned?6:2, horizontal: isPinned?0:4),
      decoration: isPinned
          ? BoxDecoration(color:Colors.yellow.shade50, borderRadius: BorderRadius.circular(10))
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(isPinned) ...[
            Row(
              children: [
                Icon(Icons.push_pin, size: 13, color: Colors.orange),
                const SizedBox(width: 4),
                const Text('Pinned Message', style: TextStyle(fontSize: 12, color: Colors.orange)),
              ],
            ),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Container(
                margin: const EdgeInsets.only(right:8,top:2),
                width:35,height:35,
                decoration:BoxDecoration(
                  color: isAI?Colors.purple.shade100:Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: isAI
                  ? Icon(Icons.smart_toy, color:Colors.purple, size:21)
                  : Text(msg['avatar']??'', style: const TextStyle(fontWeight:FontWeight.bold, color:Colors.white)),
              ),
              // Bubble
              Expanded(
                child: Container(
                  decoration: BoxDecoration(color:isAI?Colors.purple.shade50:Colors.blueGrey.shade50, borderRadius:BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal:12, vertical:7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(msg['sender'], style:TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color:isAI?Colors.purple[900]:Colors.black)),
                        const SizedBox(width:6),
                        if(isAI)
                          Container(padding:const EdgeInsets.symmetric(horizontal:5,vertical:1), decoration:BoxDecoration(color:Colors.purple.shade100,borderRadius:BorderRadius.circular(9)),child: const Text('AI', style:TextStyle(fontSize:10, color:Colors.purple))),
                        const Spacer(),
                        Text(msg['time']??'', style:const TextStyle(fontSize: 11, color: Colors.black54)),
                      ]),
                      Text(msg['content'], style:TextStyle(fontSize: 13, color:isAI?Colors.purple[900]:Colors.black)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
