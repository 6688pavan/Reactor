import 'package:flutter/material.dart';

class CitizenCommunityView extends StatefulWidget {
  const CitizenCommunityView({Key? key}) : super(key: key);
  @override
  State<CitizenCommunityView> createState() => _CitizenCommunityViewState();
}

class _CitizenCommunityViewState extends State<CitizenCommunityView> {
  int tab = 0;
  String message = '';
  final TextEditingController _messageController = TextEditingController();
  final channelLabels = ['Main','Food','Shelter','Water','Medical'];
  final List<List<Map<String, dynamic>>> channelMsgs = [
    [
      {
        'user':'Reactor AI','message':'🚨 ALERT: Heavy rainfall expected in Riverside District. Stay vigilant.','time':'10:45','pinned':true,'ai':true
      },
      {
        'user':'Reactor AI','message':'📍 Emergency Shelter opened at Downtown Community Center. Capacity: 200 people.','time':'10:30','pinned':true,'ai':true
      },
      {
        'user':'Sarah M.','message':'Water level rising on Main Street. Avoid this area! #FloodHelp','time':'10:15','tag':'#FloodHelp'
      },
      {
        'user':'John D.','message':'Our family is safe at the community shelter. Thank you to all reactors!','time':'10:00'
      },
    ],
    [
      {'user':'Reactor AI','message':'🆘 NEW REQUEST: Food needed at 456 River Road. Priority: High','time':'10:50','ai':true},
      {'user':'Community Kitchen','message':'We have 50 meal packs ready for distribution. Location: 123 Center St.','time':'10:20'},
      {'user':'Mike R.','message':'Can someone help deliver food to families on Elm Street?','time':'9:30'},
    ],
    [
      {'user':'Reactor AI','message':'🆘 NEW REQUEST: Shelter needed near Park Avenue. 4 people (2 adults, 2 children)','time':'10:55','ai':true},
      {'user':'City Council','message':'High School Gym now open as emergency shelter. 150 beds available.','time':'10:10'},
      {'user':'Anna K.','message':'Our church basement can accommodate 30 people. Call 555-0123.','time':'9:15'},
    ],
    [
      {'user':'Red Cross','message':'Distributing bottled water at 5 locations across the city. Check map for nearest point.','time':'10:40'},
      {'user':'Tom H.','message':'Water purification tablets available at my store - 234 Oak St. Free of charge.','time':'9:50'},
    ],
    [
      {'user':'Reactor AI','message':'🆘 NEW REQUEST: Medical assistance needed at 789 Maple Drive. Elderly patient, diabetes.','time':'11:00','ai':true},
      {'user':'Dr. Patel','message':'Mobile medical unit active. Call 911 for emergencies, or 555-CARE for non-urgent issues.','time':'10:25'},
    ]
  ];
  
  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final chat = channelMsgs[tab];
    return Column(
      children: [
        // Header
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(22),bottomRight: Radius.circular(22)),
          ),
          padding: const EdgeInsets.fromLTRB(12,19,12,14),
          child: Row(
            children:[
              const Text('Community Hub', style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:17)),
              const Spacer(),
              Row(children: [
                Container(width:8,height:8,decoration:const BoxDecoration(color:Colors.green,shape:BoxShape.circle)),
                const SizedBox(width:5),
                const Text('284 online', style:TextStyle(color:Colors.white)),
              ])
            ],
          ),
        ),
        // Channel Tabs
        Padding(
          padding: const EdgeInsets.symmetric(vertical:7,horizontal:5),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children:[
              for(var i=0;i<channelLabels.length;i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:5),
                  child: ChoiceChip(
                    label: Text(channelLabels[i]),
                    selected: tab==i,
                    onSelected: (_) => setState(()=>tab=i),
                    selectedColor: Colors.purple,
                    labelStyle: TextStyle(color: tab==i?Colors.white:Colors.purple),
                  ),
                )
            ]),
          ),
        ),
        // Chat scroller
        Expanded(
          child: Column(
            children: [
              Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal:8,vertical:9),
                      itemCount: chat.length,
                      itemBuilder: (ctx,i){
                        final m = chat[i];
                        final c = m['ai']==true?Colors.blue:Colors.purple;
                        return Card(
                          color: m['pinned']==true?Colors.blue.shade50:Colors.white,
                          elevation: m['pinned']==true?6:1,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          margin: const EdgeInsets.only(bottom:7),
                          child: Padding(
                            padding: const EdgeInsets.all(11),
                            child: Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                              if(m['pinned']==true)
                                Row(mainAxisSize:MainAxisSize.min,children:[const Icon(Icons.push_pin,size:13,color:Colors.blue),const SizedBox(width:3),Text('Pinned Message',style:TextStyle(fontSize:11,color:Colors.blue))]),
                              Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
                                CircleAvatar(backgroundColor: c.withOpacity(0.19),child:Text((m['user'] as String)[0],style:TextStyle(color:c)),),
                                const SizedBox(width:5),
                                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                                  Row(children:[Text(m['user'] as String,style:TextStyle(color:c,fontWeight:FontWeight.bold)),const SizedBox(width:6),Text(m['time'] as String,style:const TextStyle(fontSize:11,color:Colors.grey))]),
                                  Text(m['message'] as String, style:const TextStyle(fontSize:13)),
                                  if(m['tag']!=null)
                                    Container(margin:const EdgeInsets.only(top:2),padding:const EdgeInsets.symmetric(horizontal:6,vertical:2),decoration:BoxDecoration(color:Colors.purple.shade50,borderRadius:BorderRadius.circular(8)),child:Text(m['tag'] as String,style:const TextStyle(fontSize:11,color:Colors.purple))),
                                ])),
                              ])
                            ]),
                          )
                        );
                      },
                    ),
                  ),
                  // Input box
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal:8,vertical:6),
                    child: Column(
                      children:[
                        Row(children:[
                          Expanded(child:TextField(
                            decoration:const InputDecoration(
                              hintText: 'Type a message...',border:OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(13)),borderSide:BorderSide.none),filled:true,fillColor:Color(0xFFF3EBFC)),
                            onChanged:(v)=>setState(()=>message=v),
                            onSubmitted:(v){
                              setState(()=>message='');
                              _messageController.clear();
                            },
                            controller:_messageController,
                          )),
                          const SizedBox(width:6),
                          FloatingActionButton(
                            heroTag: "community_send",
                            backgroundColor:Colors.purple, mini:true,
                            onPressed:(){
                              setState(()=>message='');
                              _messageController.clear();
                            },
                            child:const Icon(Icons.send),
                          ),
                        ]),
                        Padding(
                          padding: const EdgeInsets.only(top:6),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(children:[
                              for(final tag in ['#FloodHelp','#SafeZone','#ResponderNearMe']) Padding(padding:const EdgeInsets.symmetric(horizontal:3),child:Chip(label:Text(tag,style:const TextStyle(fontSize:11,color:Colors.purple)),backgroundColor:Colors.purple.shade50)),
                            ]),
                          ),
                        )
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
