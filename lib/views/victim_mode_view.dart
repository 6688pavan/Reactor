import 'package:flutter/material.dart';

class VictimModeView extends StatelessWidget {
  const VictimModeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                Container(
                  width: 85, height: 85,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.warning, color: Colors.orange, size: 45),
                ),
                const SizedBox(height: 16),
                const Text('Victim Mode Activated', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23)),
                const SizedBox(height: 7),
                const Text(
                  'You\'re now in Citizen/Victim mode and can request assistance',
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 27),
                // What happens next
                Card(
                  color: Colors.orange.shade50,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(17),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('What happens next?',style:TextStyle(fontWeight:FontWeight.bold)),
                        SizedBox(height:6),
                        _Bullet('Your reactor duties are paused'),
                        _Bullet('You can submit SOS requests for help'),
                        _Bullet('Chat with AI for guidance'),
                        _Bullet('All your reactor activity is saved'),
                      ],
                    ),
                  ),
                ),
                // Features grid
                const Text('Available features in Victim Mode:', style: TextStyle(fontSize:13, color:Colors.grey)),
                const SizedBox(height: 10),
                Row(children: [
                  _FeatureCard(icon:Icons.chat, title:'AI Chat',color:Colors.blue,subtitle:'Get help'),
                  SizedBox(width:8),
                  _FeatureCard(icon:Icons.error, title:'SOS Alert',color:Colors.red,subtitle:'Request aid'),
                ]),
                const SizedBox(height: 9),
                Row(children: [
                  _FeatureCard(icon:Icons.place, title:'Location',color:Colors.green,subtitle:'Share position'),
                  SizedBox(width:8),
                  _FeatureCard(icon:Icons.shield, title:'Safety Tips',color:Colors.purple,subtitle:'Stay safe'),
                ]),
                const SizedBox(height: 18),
                // Back to Reactor
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal:16,vertical:14),
                    child: Row(
                      children: [
                        CircleAvatar(backgroundColor:Colors.blue,child:Icon(Icons.shield,color:Colors.white)),
                        const SizedBox(width: 11),
                        const Expanded(child:Text('Return to Reactor Mode', style: TextStyle(fontWeight: FontWeight.bold))),
                        const Text('Switch back anytime',style:TextStyle(fontSize:12, color:Colors.blueGrey)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height:16),
                // Action buttons
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(primary:Colors.orange,minimumSize:const Size.fromHeight(44)),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Continue to Victim Mode'),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(height:9),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Back to Reactor Dashboard'),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Your reactor profile and progress will be preserved',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text, {Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('• ', style: TextStyle(fontSize:17, color:Colors.orange)),
      Expanded(child: Text(text, style:const TextStyle(fontSize:13))),
    ],
  );
}
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final String subtitle;
  const _FeatureCard({required this.icon,required this.title,required this.color,required this.subtitle});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      color: color.withOpacity(0.12),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            CircleAvatar(backgroundColor:color,child:Icon(icon,color:Colors.white)),
            const SizedBox(height:7),
            Text(title,style:TextStyle(fontWeight:FontWeight.bold)),
            Text(subtitle, style: const TextStyle(fontSize:11, color:Colors.grey)),
          ],
        ),
      ),
    ),
  );
}
