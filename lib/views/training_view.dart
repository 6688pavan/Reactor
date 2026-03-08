import 'package:flutter/material.dart';
import '../widgets/training_module_card.dart';
import '../widgets/certification_card.dart';
import '../widgets/achievement_badge.dart';
import 'quiz_list_view.dart';
import 'training_content_view.dart';
import '../data/training_data.dart';
import '../services/language_service.dart';

class TrainingView extends StatefulWidget {
  const TrainingView({Key? key}) : super(key: key);
  @override
  State<TrainingView> createState() => _TrainingViewState();
}

class _TrainingViewState extends State<TrainingView> {
  int tab = 0;
  int hearts = 5;
  int currentLevel = 5; // Reactor Level
  int earnedXP = 325;
  int nextLevelXP = 500;
  String get message => LanguageService().tr('reactor_message');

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
    // Reactor specific modules or shared
    final modules = [
      {
        'id': 1,
        'title': 'Advanced Rescue Communication',
        'description': 'Learn effective communication strategies during emergency response',
        'duration': '25 min',
        'progress': 100,
        'status': 'completed', // completed, in-progress, locked
        'points': 50,
        'lessons': 5,
        'xp': 50,
        'locked': false,
        'completed': true
      },
      {
        'id': 2,
        'title': 'Emergency Triage',
        'description': 'Master the art of prioritizing victims based on severity',
        'duration': '30 min',
        'progress': 60,
        'status': 'in-progress',
        'points': 75,
        'lessons': 6,
        'xp': 75,
        'locked': false,
        'completed': false
      },
      {
        'id': 3,
        'title': 'Flood Logistics & Safety',
        'description': 'Navigate flood zones safely and efficiently',
        'duration': '20 min',
        'progress': 0,
        'status': 'locked',
        'points': 60,
        'lessons': 4,
        'xp': 60,
        'locked': true,
        'completed': false
      },
      {
        'id': 4,
        'title': 'How to Assemble A First-Aid Kit',
        'description': 'Learn what goes into a first aid kit and how to maintain it.',
        'duration': '30-45 min',
        'progress': 0,
        'status': 'not-started', 
        'points': 100,
        'lessons': 1,
        'xp': 100,
        'locked': false,
        'completed': false,
        'image': 'assets/images/Emergency_First-Aid_Instructions.png'
      },
    ];

    final achievements = [
      {'icon': '🚀', 'name': 'Quick Start', 'color': Colors.blue.shade100},
      {'icon': '🤝', 'name': 'Team Player', 'color': Colors.green.shade100},
      {'icon': '⭐', 'name': 'Dedicated', 'color': Colors.purple.shade100},
      {'icon': '🏆', 'name': 'Hero', 'color': Colors.yellow.shade100},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header matching Citizen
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
                            Text(LanguageService().tr('reactor_training_center'), style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:18)),
                            Text(LanguageService().tr('sharpen_skills'), style:const TextStyle(color:Colors.white70)),
                          ],
                        ),
                        // Stats or decorative
                        Row(children:[for(var i=0;i<hearts;i++)const Icon(Icons.shield,color:Colors.white,size:20)])
                      ],
                    ),
                    const SizedBox(height:12),
                    // Stats Row
                    Row(
                      children:[
                        _MiniStat(icon:Icons.local_fire_department,label:LanguageService().tr('streak'),value:'12d',color:Colors.orange),
                        const SizedBox(width:8),
                        _MiniStat(icon:Icons.emoji_events,label:LanguageService().tr('level'),value:'$currentLevel',color:Colors.yellow),
                        const SizedBox(width:8),
                        _MiniStat(icon:Icons.flash_on,label:LanguageService().tr('xp'),value:'$earnedXP',color:Colors.blue),
                      ],
                    ),
                     const SizedBox(height:12),
                    // Message Box
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children:[const Text('💡', style:TextStyle(fontSize:24)),const SizedBox(width:9),Expanded(child:Text(message,style:const TextStyle(color:Colors.white,fontSize:13)))],
                      ),
                    ),
                     const SizedBox(height:10),
                    // Progress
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

              // Badges
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:16, vertical:12),
                child: Row(
                  children:[
                    Text(LanguageService().tr('professional_badges'), style:const TextStyle(fontWeight:FontWeight.bold)),
                    const Spacer(),
                    ...achievements.map((a)=>Padding(
                      padding: const EdgeInsets.symmetric(horizontal:4.0),
                      child: CircleAvatar(backgroundColor:a['color'] as Color, radius:18, child:Text(a['icon'] as String)),
                    ))
                  ],
                ),
              ),

              // Quizzes
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(LanguageService().tr('skill_checks'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const QuizListView(isCitizen: false),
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
                          _ReactorQuizCard(
                            title: 'Protocol Alpha',
                            emoji: '🚨',
                            questions: 10,
                            points: 100,
                            imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
                            onTap: () {
                               Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const QuizListView(
                                      category: 'first_aid', // reusing for now
                                      isCitizen: false,
                                    ),
                                  ),
                                );
                            },
                          ),
                          const SizedBox(width: 12),
                          _ReactorQuizCard(
                            title: 'Hazard Mgmt',
                            emoji: '⚠️',
                            questions: 8,
                            points: 80,
                            imagePath: 'assets/images/Emergency_Blanket.png',
                            onTap: () {
                               Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const QuizListView(
                                      category: 'safety',
                                      isCitizen: false,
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

              // Modules List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                     ...modules.map((m) => Padding(
                       padding: const EdgeInsets.only(bottom: 8.0),
                       child: _ModuleCard(m: m, onTap: () {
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
                                     gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
                                     borderRadius: BorderRadius.circular(16),
                                   ),
                                   child: const Icon(Icons.construction, color: Colors.white, size: 34),
                                 ),
                                 const SizedBox(height: 18),
                                 const Text('Coming Soon 🚧', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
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
                                       backgroundColor: Colors.blue,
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
                       }),
                     )),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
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


class _ModuleCard extends StatelessWidget {
  final Map<String, dynamic> m;
  final VoidCallback onTap;
  const _ModuleCard({required this.m, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
        color: m['locked'] == true ? Colors.grey.shade100 : m['completed'] == true ? Colors.green.shade50 : Colors.white,
        child: InkWell(
          onTap: onTap,
          child: ListTile(
            leading: Text(m['title'].substring(0,2), style:const TextStyle(fontSize:25)),
            title: Text(m['title'], style:const TextStyle(fontWeight:FontWeight.bold)),
            subtitle: Text(m['description'], maxLines:2, overflow:TextOverflow.ellipsis),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                Row(mainAxisSize:MainAxisSize.min,children:[
                  const Icon(Icons.access_time,size:17,color:Colors.black54),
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
        ),
      );
  }
}

class _ReactorQuizCard extends StatelessWidget {
  final String title;
  final String emoji;
  final int questions;
  final int points;
  final String imagePath;
  final VoidCallback onTap;

  const _ReactorQuizCard({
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
            colors: [Colors.blue.shade700, Colors.blue.shade400], // More professional blue for Reactor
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
