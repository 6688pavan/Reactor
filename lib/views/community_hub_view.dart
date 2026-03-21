import 'package:flutter/material.dart';
import '../widgets/channel_selector.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/leaderboard_card.dart';
import '../widgets/achievement_badge.dart';
import '../services/mesh_service.dart';
import '../services/language_service.dart';
import '../widgets/spinning_refresh_icon.dart';

class CommunityHubView extends StatefulWidget {
  const CommunityHubView({Key? key}) : super(key: key);
  @override
  State<CommunityHubView> createState() => _CommunityHubViewState();
}

class _CommunityHubViewState extends State<CommunityHubView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final MeshService _meshService = MeshService();
  String selectedChannel = 'main';
  String message = '';
  
  // Keep the channels for UI structure, but currently we only broadcast to everyone
  List<Map<String, dynamic>> get channels => [
    {'id':'main',    'label': LanguageService().tr('channel_main'),    'unread':0},
    {'id':'food',    'label': LanguageService().tr('channel_food'),    'unread':0},
    {'id':'shelter', 'label': LanguageService().tr('channel_shelter'), 'unread':0},
    {'id':'water',   'label': LanguageService().tr('channel_water'),   'unread':0},
    {'id':'medical', 'label': LanguageService().tr('channel_medical'), 'unread':0},
  ];

  final leaderboard = [
    { 'rank': 1, 'name': 'Alex Martinez', 'points': 1250, 'missions': 42, 'avatar': 'AM' },
    { 'rank': 2, 'name': 'Jordan Lee', 'points': 1180, 'missions': 38, 'avatar': 'JL' },
    { 'rank': 3, 'name': 'You', 'points': 950, 'missions': 32, 'avatar': 'YO', 'isCurrentUser': true },
    { 'rank': 4, 'name': 'Sam Cooper', 'points': 890, 'missions': 28, 'avatar': 'SC' },
    { 'rank': 5, 'name': 'Taylor Kim', 'points': 820, 'missions': 25, 'avatar': 'TK' },
  ];
  List<Map<String, dynamic>> get badges => [
    {'icon': '🚀', 'name': LanguageService().tr('reactor_badge_quick_start'), 'color': Colors.blue.shade100},
    {'icon': '🤝', 'name': LanguageService().tr('reactor_badge_team_player'), 'color': Colors.green.shade100},
    {'icon': '⭐', 'name': LanguageService().tr('reactor_badge_dedicated'),   'color': Colors.purple.shade100},
    {'icon': '🏆', 'name': LanguageService().tr('reactor_badge_hero'),        'color': Colors.yellow.shade100},
  ];

  late TextEditingController _textController;

  void _onLocaleChange() => setState(() {});

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _textController = TextEditingController();
    _meshService.addListener(_onMeshUpdate);
    LanguageService().currentLocale.addListener(_onLocaleChange);
    
    // Auto-start mesh networking
    WidgetsBinding.instance.addPostFrameCallback((_) {
       _meshService.init("Responder-${DateTime.now().second}");
    });
  }

  void _onMeshUpdate() {
   if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    _meshService.removeListener(_onMeshUpdate);
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Combine local dummy messages (if any) with mesh messages?
    // For now, let's just use mesh messages + some initial system msg
    List<dynamic> displayMessages = [
      ..._meshService.messages.map((m) {
        final sender = m['sender'] ?? '';
        final isMe   = sender == 'You';
        final isSOS  = m['isSOS'] == '1';
        final raw    = m['time'] ?? '';
        final timeStr = (raw.contains('T') && raw.length >= 16)
            ? raw.substring(11, 16)
            : (raw.length > 5 ? raw.substring(0, 5) : raw);
        return {
          'id':      m['id'] ?? m.hashCode.toString(),
          'type':    isMe ? 'me' : 'responder',
          'sender':  sender,
          'content': m['content'] ?? '',
          'time':    timeStr,
          'avatar':  isMe ? 'YO' : (sender.isNotEmpty ? sender[0].toUpperCase() : '?'),
          'isSOS':   isSOS,
          if (m['lat'] != null) 'lat': m['lat'],
          if (m['lng'] != null) 'lng': m['lng'],
        };
      }).toList().reversed,
    ];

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
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(LanguageService().tr('community_hub'), style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:20)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.hub, // Mesh icon
                                color: Colors.white, size: 16
                              ),
                              const SizedBox(width: 5),
                              Text(
                                // Show peer count or "Initializing..."
                                'Mesh: ${_meshService.connectedDevicesCount} Peers',
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                              const SizedBox(width: 6),
                              SpinningRefreshIcon(
                                isRefreshing: _meshService.isRefreshing,
                                onTap: () => _meshService.refresh(),
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height:3),
                    Text(LanguageService().tr('auto_connected_mesh'), style:const TextStyle(color:Colors.white70,fontSize:13)),
                  ],
                ),
              ),
              // Tab Bar
              TabBar(
                tabs: [
                  Tab(text: LanguageService().tr('chat')),
                  Tab(text: LanguageService().tr('leaderboard')),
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
                          child: displayMessages.isEmpty 
                          ? const Center(child: Text("No messages yet. Connect to peers!", style: TextStyle(color: Colors.grey)))
                          : ListView.builder(
                            reverse: true, // Show newest at bottom if we reversed the list
                            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                            itemCount: displayMessages.length,
                            itemBuilder: (ctx, i) {
                              final msg = displayMessages[i];
                              
                              // Adapt msg to ChatBubble expectation
                              // ChatBubble expects: id, type or isMe, sender, content, time, avatar
                              // We need to verify what fields ChatBubble uses.
                              // Assuming ChatBubble logic:
                              // if type=='me' -> right side.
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
                                  decoration: InputDecoration(
                                    hintText: LanguageService().tr('type_message'),
                                    border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide.none),
                                    filled: true,
                                  ),
                                  onChanged: (v) => message = v, // don't setState here to avoid rebuilds on every char
                                  controller: _textController,
                                  onSubmitted: (v) => _sendMessage(),
                                ),
                              ),
                              const SizedBox(width: 7),
                              ElevatedButton(
                                child: const Icon(Icons.send, size:18),
                                style: ElevatedButton.styleFrom(shape:const CircleBorder(), padding:const EdgeInsets.all(12)),
                                onPressed: _sendMessage,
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
                          children: [
                            _StatCard(label: LanguageService().tr('your_rank'), value: '#3', color: Colors.blue, icon: Icons.trending_up),
                            const SizedBox(width: 9),
                            _StatCard(label: LanguageService().tr('total_points'), value: '950', color: Colors.amber, icon: Icons.emoji_events),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical:8.0, horizontal:7),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LanguageService().tr('top_reactors'), style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                ...leaderboard.map((e) => LeaderboardCard(entry: e)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(LanguageService().tr('your_achievements'), style: const TextStyle(fontWeight: FontWeight.bold)),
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

  void _sendMessage() {
    if (_textController.text.trim().isEmpty) return;
    _meshService.broadcastMessage(_textController.text.trim());
    _textController.clear();
    message = '';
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
        color: color.withValues(alpha: 0.17),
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
