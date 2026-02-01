import 'package:flutter/material.dart';
import '../widgets/channel_selector.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/leaderboard_card.dart';
import '../widgets/achievement_badge.dart';

class CommunityHubView extends StatefulWidget {
  const CommunityHubView({Key? key}) : super(key: key);
  @override
  State<CommunityHubView> createState() => _CommunityHubViewState();
}

class _CommunityHubViewState extends State<CommunityHubView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedChannel = 'main';
  String message = '';

  final channels = [
    {'id':'main','label':'Main','unread':5},
    {'id':'food','label':'Food','unread':2},
    {'id':'shelter','label':'Shelter','unread':0},
    {'id':'water','label':'Water','unread':1},
    {'id':'medical','label':'Medical','unread':3},
    {'id':'clothes','label':'Clothes','unread':0},
  ];
  final messages = [
    {
      'id': 1, 'type': 'ai', 'sender': 'Reactor AI',
      'content': 'New SOS alert: Medical assistance needed at District 5, Sector B. Victim: Sarah Johnson. High priority.',
      'time': '2 min ago', 'isPinned': true,
    },
    {
      'id': 2, 'type': 'responder', 'sender': 'Alex Martinez', 'avatar':'AM',
      'content': 'I can take the Sarah Johnson case. I\'m nearby.', 'time': '1 min ago',
    },
    {
      'id': 3, 'type': 'ai', 'sender': 'Reactor AI',
      'content': 'Assignment confirmed. Alex Martinez assigned to Sarah Johnson\'s case.', 'time': '1 min ago',
    },
    {
      'id': 4, 'type': 'responder', 'sender': 'Jordan Lee', 'avatar':'JL',
      'content': 'Just finished delivering food supplies to the Williams family. They\'re safe now.', 'time': '5 min ago',
    },
  ];
  final leaderboard = [
    { 'rank': 1, 'name': 'Alex Martinez', 'points': 1250, 'missions': 42, 'avatar': 'AM' },
    { 'rank': 2, 'name': 'Jordan Lee', 'points': 1180, 'missions': 38, 'avatar': 'JL' },
    { 'rank': 3, 'name': 'You', 'points': 950, 'missions': 32, 'avatar': 'YO', 'isCurrentUser': true },
    { 'rank': 4, 'name': 'Sam Cooper', 'points': 890, 'missions': 28, 'avatar': 'SC' },
    { 'rank': 5, 'name': 'Taylor Kim', 'points': 820, 'missions': 25, 'avatar': 'TK' },
  ];
  final badges = [
    {'icon': '🚀', 'name': 'Quick Start', 'color': Colors.blue.shade100},
    {'icon': '🤝', 'name': 'Team Player', 'color': Colors.green.shade100},
    {'icon': '⭐', 'name': 'Dedicated', 'color': Colors.purple.shade100},
    {'icon': '🏆', 'name': 'Hero', 'color': Colors.yellow.shade100},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Community Hub', style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:20)),
                    SizedBox(height:3),
                    Text('248 reactors online', style:TextStyle(color:Colors.white70,fontSize:13)),
                  ],
                ),
              ),
              // Tab Bar
              TabBar(
                tabs: const [
                  Tab(text: 'Chat'),
                  Tab(text: 'Leaderboard'),
                ],
                controller: _tabController,
                indicatorColor: Colors.purple,
                labelColor: Colors.purple,
                unselectedLabelColor: Colors.black54,              
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // CHAT
                    Column(
                      children: [
                        // Channels
                        Container(
                          alignment: Alignment.centerLeft,
                          child: ChannelSelector(
                            channels: channels,
                            selected: selectedChannel,
                            onChannelSelected: (id) => setState(() => selectedChannel=id),
                          ),
                        ),
                        const Divider(),
                        // Messages
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                            itemCount: messages.length,
                            itemBuilder: (ctx, i) {
                              final msg = messages[i];
                              return ChatBubble(msg: msg);
                            },
                          ),
                        ),
                        // Message input
                        Container(
                          padding: const EdgeInsets.all(8),
                          color: Colors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: const InputDecoration(
                                    hintText: 'Type a message...',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide.none),
                                    filled: true,
                                  ),
                                  onChanged: (v) => setState(()=>message=v),
                                  onSubmitted: (v){
                                    // Send logic here
                                    setState(()=>message='');
                                  },
                                  controller: TextEditingController(text: message),
                                ),
                              ),
                              const SizedBox(width: 7),
                              ElevatedButton(
                                child: const Icon(Icons.send, size:18),
                                style: ElevatedButton.styleFrom(shape:const CircleBorder(), padding:const EdgeInsets.all(12)),
                                onPressed: (){ setState(()=>message=''); },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // LEADERBOARD
                    ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      children: [
                        Row(
                          children: const [
                            _StatCard(label: 'Your Rank', value: '#3', color: Colors.blue, icon: Icons.trending_up),
                            SizedBox(width: 9),
                            _StatCard(label: 'Total Points', value: '950', color: Colors.amber, icon: Icons.emoji_events),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical:8.0, horizontal:7),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Top Reactors', style: TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                ...leaderboard.map((e) => LeaderboardCard(entry: e)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text('Your Achievements', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 9),
                        Row(
                          children: [
                            for (final badge in badges)
                              Expanded(child: AchievementBadge(
                                icon: badge['icon'] as String,
                                name: badge['name'] as String,
                                color: badge['color'] as Color,
                              )),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _StatCard({required this.label, required this.value, required this.color, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.17),
        child: Padding(
          padding: const EdgeInsets.only(top:13, bottom:13),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 3),
              Text(label, style: TextStyle(color: color, fontSize:12)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
