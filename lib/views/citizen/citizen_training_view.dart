import 'package:flutter/material.dart';
import '../quiz_list_view.dart';
import '../../services/language_service.dart';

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
  String get message => LanguageService().tr('rex_roar_message');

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
  List<Map<String, dynamic>> get achievements => [
    {'icon':'🎯','name': LanguageService().tr('achievement_first_steps'),   'unlocked':true, 'color':Colors.blue},
    {'icon':'🔥','name': LanguageService().tr('achievement_week_warrior'),  'unlocked':true, 'color':Colors.orange},
    {'icon':'⭐','name': LanguageService().tr('achievement_knowledge_hunter'),'unlocked':false,'color':Colors.yellow},
    {'icon':'🦖','name': LanguageService().tr('achievement_dino_master'),   'unlocked':false,'color':Colors.green},
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
      child: Column(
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
                    children: [
                      Text(LanguageService().tr('rexs_training_academy'), style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:18)),
                      Text(LanguageService().tr('level_up_dino'), style:const TextStyle(color:Colors.white70)),
                    ],
                  ),
                  Row(children:[for(var i=0;i<hearts;i++)const Icon(Icons.favorite,color:Colors.redAccent,size:22)])
                ],
              ),
              const SizedBox(height:8),
              Row(
                children:[
                  _MiniStat(icon:Icons.local_fire_department,label:LanguageService().tr('streak'),value:'${streak}d',color:Colors.orange),
                  const SizedBox(width:8),
                  _MiniStat(icon:Icons.emoji_events,label:LanguageService().tr('level'),value:'$currentLevel',color:Colors.yellow),
                  const SizedBox(width:8),
                  _MiniStat(icon:Icons.flash_on,label:LanguageService().tr('xp'),value:'$earnedXP',color:Colors.blue),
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
                  Text(LanguageService().tr('next_level'), style:const TextStyle(color:Colors.white, fontSize:13)),
                  Text('$earnedXP / $nextLevelXP ${LanguageService().tr('xp')}', style:const TextStyle(color:Colors.white70)),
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
              Text(LanguageService().tr('recent_achievements'), style:const TextStyle(fontWeight:FontWeight.bold)),
              const Spacer(),
              ...achievements.map((a)=>Padding(
                padding: const EdgeInsets.symmetric(horizontal:4.0),
                child: CircleAvatar(backgroundColor:a['color'] as Color, radius:18, child:Text(a['icon'] as String)),
              ))
            ],
          ),
        ),
        // Quizzes Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(LanguageService().tr('rexs_quizzes'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const QuizListView(isCitizen: true),
                        ),
                      );
                    },
                    child: Text(LanguageService().tr('view_all')),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _CitizenQuizCard(
                      title: 'First Aid Kit',
                      emoji: '🩹',
                      questions: 5,
                      points: 50,
                      imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const QuizListView(
                              category: 'first_aid',
                              isCitizen: true,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    _CitizenQuizCard(
                      title: 'Flood Safety',
                      emoji: '🌊',
                      questions: 4,
                      points: 50,
                      imagePath: 'assets/images/Emergency_Blanket.png',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const QuizListView(
                              category: 'safety',
                              isCitizen: true,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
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
                return Column(
                  children:[
                    TabBar(
                      labelColor: Colors.purple[700],
                      unselectedLabelColor: Colors.grey,
                      onTap: (i)=>setState(()=>tab=i),
                      tabs: [
                        Tab(text:LanguageService().tr('baby_rex')),
                        Tab(text:LanguageService().tr('teen_rex')),
                        Tab(text:LanguageService().tr('king_rex')),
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
      ),
    ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon; final String label; final String value; final Color color;
  const _MiniStat({required this.icon,required this.label,required this.value,required this.color});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      color: color.withValues(alpha: 0.17),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 3),
            Flexible(
              child: Text(
                '$label $value',
                style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    ),
  );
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
          onTap: () => _showComingSoon(ctx, m['title'] as String),
          leading: Text(m['title'].substring(0,2), style:const TextStyle(fontSize:25)),
          title: Text(m['title'], style:const TextStyle(fontWeight:FontWeight.bold)),
          subtitle: Text(m['desc'], maxLines:2, overflow:TextOverflow.ellipsis),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Row(mainAxisSize:MainAxisSize.min,children:[
                const Icon(Icons.access_time,size:17,color:Colors.black54),
                Text(m['duration'],style:const TextStyle(fontSize:11)),
              ]),
              const SizedBox(height:3),
              Container(
                decoration: BoxDecoration(color:Colors.yellow.withValues(alpha:0.19),borderRadius:BorderRadius.circular(8)),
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

  void _showComingSoon(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.purple, Colors.pink]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.construction, color: Colors.white, size: 34),
            ),
            const SizedBox(height: 18),
            const Text('Coming Soon 🦖', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 8),
            Text(
              'This learning module is under construction.\nCheck back in a future update!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, height: 1.4),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Got it!', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CitizenQuizCard extends StatelessWidget {
  final String title;
  final String emoji;
  final int questions;
  final int points;
  final String imagePath;
  final VoidCallback onTap;

  const _CitizenQuizCard({
    required this.title,
    required this.emoji,
    required this.questions,
    required this.points,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade400, Colors.pink.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 28)),
                const Spacer(),
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.quiz,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.help_outline, color: Colors.white70, size: 12),
                const SizedBox(width: 3),
                Text(
                  '$questions Q',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.stars, color: Colors.amber, size: 12),
                const SizedBox(width: 3),
                Text(
                  '$points XP',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
