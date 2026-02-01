import 'package:flutter/material.dart';

class CitizenTrainingView extends StatefulWidget {
  const CitizenTrainingView({Key? key}) : super(key: key);
  @override
  State<CitizenTrainingView> createState() => _CitizenTrainingViewState();
}

class _CitizenTrainingViewState extends State<CitizenTrainingView> with SingleTickerProviderStateMixin {
  int tab = 0;
  int hearts = 5;
  int streak = 7;
  int currentLevel = 3;
  int earnedXP = 185;
  int nextLevelXP = 250;
  String message = "ROAR! Let's conquer this flood knowledge! 🦖";

  final modules = [
    [
      {'title':'🌊 Flood Detective 101','desc':"Become a flood-spotting superhero! Learn to predict floods like Rex predicts snack time",'duration':'10 min','xp':50,'completed':true,'locked':false},
      {'title':'🛡️ Safety Ninja Basics','desc':'Master the ancient art of staying safe! More useful than Rex\'s tiny arms','duration':'15 min','xp':75,'completed':true,'locked':false},
      {'title':'🎒 Ultimate Survival Pack','desc':'Pack like a pro! Build a kit that even Rex would be jealous of','duration':'12 min','xp':60,'completed':false,'locked':false},
    ],
    [
      {'title':'🏥 Medic Master Quest','desc':"Heal like a boss! Rex may have small arms but you\'ll have healing hands",'duration':'20 min','xp':100,'completed':false,'locked':false},
      {'title':'🚁 Escape Artist Academy','desc':'Learn evacuation tricks that would make even speedy dinos jealous!','duration':'18 min','xp':90,'completed':false,'locked':false},
      {'title':'🌊 Aqua Hero Training','desc':'Master water rescues! Rex couldn\'t swim, but you can save lives!','duration':'25 min','xp':120,'completed':false,'locked':true},
    ],
    [
      {'title':'👑 Alpha Leader Summit','desc':'Lead like the king of dinosaurs! Command your community response team','duration':'30 min','xp':150,'completed':false,'locked':true},
      {'title':'⚡ Elite Trauma Wizard','desc':'Ultimate healing powers unlocked! Handle emergencies like a prehistoric pro','duration':'35 min','xp':180,'completed':false,'locked':true},
    ],
  ];
  final achievements = [
    {'icon':'🎯','name':'First Steps','unlocked':true,'color':Colors.blue},
    {'icon':'🔥','name':'Week Warrior','unlocked':true,'color':Colors.orange},
    {'icon':'⭐','name':'Knowledge Hunter','unlocked':false,'color':Colors.yellow},
    {'icon':'🦖','name':'Dino Master','unlocked':false,'color':Colors.green},
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.purple, Colors.pink, Colors.orange]),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
          ),
          padding: const EdgeInsets.fromLTRB(18,18,18,11),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Rex's Training Academy", style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:18)),
                      Text('Level up with your dino buddy! 🦖', style:TextStyle(color:Colors.white70)),
                    ],
                  ),
                  Row(children:[for(var i=0;i<hearts;i++)const Icon(Icons.favorite,color:Colors.redAccent,size:22)])
                ],
              ),
              const SizedBox(height:8),
              Row(
                children:[
                  _MiniStat(icon:Icons.local_fire_department,label:'Streak',value:'${streak}d',color:Colors.orange),
                  const SizedBox(width:8),
                  _MiniStat(icon:Icons.emoji_events,label:'Level',value:'$currentLevel',color:Colors.yellow),
                  const SizedBox(width:8),
                  _MiniStat(icon:Icons.flash_on,label:'XP',value:'$earnedXP',color:Colors.blue),
                ],
              ),
              const SizedBox(height:12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                child: Row(
                  children:[const Text('🦖', style:TextStyle(fontSize:27)),const SizedBox(width:9),Expanded(child:Text(message,style:const TextStyle(color:Colors.white,fontSize:13)))],
                ),
              ),
              const SizedBox(height:10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Next Level', style:TextStyle(color:Colors.white, fontSize:13)),
                  Text('$earnedXP / $nextLevelXP XP', style:const TextStyle(color:Colors.white70)),
                ],
              ),
              SizedBox(
                height:7,
                child: LinearProgressIndicator(
                  value: earnedXP/nextLevelXP, color:Colors.yellow, backgroundColor:Colors.white24),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:16, vertical:12),
          child: Row(
            children:[
              const Text('Recent Achievements', style:TextStyle(fontWeight:FontWeight.bold)),
              const Spacer(),
              ...achievements.map((a)=>Padding(
                padding: const EdgeInsets.symmetric(horizontal:4.0),
                child: CircleAvatar(backgroundColor:a['color'] as Color, radius:18, child:Text(a['icon'] as String)),
              ))
            ],
          ),
        ),
        // Tabs
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:10),
          child: DefaultTabController(
            length:3,
            initialIndex:tab,
            child: Builder(
              builder: (ctx){
                final tc = DefaultTabController.of(ctx);
                return Column(
                  children:[
                    TabBar(
                      labelColor: Colors.purple[700],
                      unselectedLabelColor: Colors.grey,
                      onTap: (i)=>setState(()=>tab=i),
                      tabs: const [
                        Tab(text:'🌱 Baby Rex'),
                        Tab(text:'🦕 Teen Rex'),
                        Tab(text:'🦖 King Rex'),
                      ]
                    ),
                    SizedBox(
                      height:275,
                      child: TabBarView(
                        children:[
                          _ModuleList(modules[0]),
                          _ModuleList(modules[1]),
                          _ModuleList(modules[2]),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
          )
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon; final String label; final String value; final Color color;
  const _MiniStat({required this.icon,required this.label,required this.value,required this.color});
  @override
  Widget build(BuildContext context) => Expanded(child:Card(color:color.withOpacity(0.17),child:Padding(padding:const EdgeInsets.all(7),child:Row(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:color,size:15),const SizedBox(width:3),Text(label,style:TextStyle(color:color,fontSize:11)),const SizedBox(width:2),Text(value,style:TextStyle(fontWeight:FontWeight.bold,color:color))],),),));
}

class _ModuleList extends StatelessWidget {
  final List modules;
  const _ModuleList(this.modules);
  @override
  Widget build(BuildContext context) => ListView.builder(
    itemCount: modules.length,
    itemBuilder: (ctx,i){
      final m = modules[i];
      return Card(
        color: m['locked'] ? Colors.grey.shade100 : m['completed'] ? Colors.green.shade50 : Colors.white,
        child: ListTile(
          leading: Text(m['title'].substring(0,2), style:const TextStyle(fontSize:25)),
          title: Text(m['title'], style:const TextStyle(fontWeight:FontWeight.bold)),
          subtitle: Text(m['desc'], maxLines:2, overflow:TextOverflow.ellipsis),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Row(mainAxisSize:MainAxisSize.min,children:[
                const Icon(Icons.access_time,size:17,color:Colors.grey),
                Text(m['duration'],style:const TextStyle(fontSize:11)),
              ]),
              const SizedBox(height:3),
              Container(
                decoration: BoxDecoration(color:Colors.yellow.withOpacity(0.19),borderRadius:BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(horizontal:7,vertical:2),
                child: Row(mainAxisSize: MainAxisSize.min,children:[
                  const Icon(Icons.flash_on,color:Colors.yellow,size:13),
                  Text('+${m['xp']} XP',style:const TextStyle(fontSize:11,color:Colors.orange)),
                ]),
              )
            ],
          ),
        ),
      );
    }
  );
}
