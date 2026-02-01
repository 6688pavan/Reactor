import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
import 'views/map_view.dart';
import 'views/ai_match_view.dart';
import 'views/training_view.dart';
import 'views/community_hub_view.dart';
import 'views/citizen/citizen_nav.dart'; // Corrected import for CitizenNavBar

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Ensure status bar and navigation bar are visible with black background
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ReactorApp());
}

class ReactorApp extends StatelessWidget {
  const ReactorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reactor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AppRoot(),
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({Key? key}) : super(key: key);
  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  UserRole? role;
  String? username;

  void handleLogin(UserRole r, String u) {
    setState(() { role = r; username = u; });
  }

  void handleLogout() {
    setState(() { role = null; username = null; });
  }

  @override
  Widget build(BuildContext context) {
    if (role == null) {
      return LoginView(onLogin: handleLogin);
    } else if (role == UserRole.citizen) {
      return CitizenNavBar(onLogout: handleLogout);
    } else {
      return MainNavigation();
    }
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({Key? key}) : super(key: key);
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  static final List<Widget> _pages = [
    HomeView(),
    MapView(),
    AIMatchView(),
    TrainingView(),
    CommunityHubView(), // Responder community hub with leaderboard
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: Colors.blue,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: "AI Match"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Training"),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: "Community"),
        ],
      ),
    );
  }
}
