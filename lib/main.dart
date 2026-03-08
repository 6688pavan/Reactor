import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'localization/localization_delegate.dart';
import 'services/language_service.dart';
import 'services/user_prefs_service.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
import 'views/map_view.dart';
import 'views/ai_match_view.dart';
import 'views/training_view.dart';
import 'views/community_hub_view.dart';
import 'views/citizen/citizen_nav.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load persisted language BEFORE runApp so all tr() calls start correct.
  await LanguageService().loadSavedLocale();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const RestartWidget(child: ReactorApp()));
}

// ─────────────────────────────────────────────────────────────────────────────
// RestartWidget: rebuilds the entire widget tree when restartApp() is called.
// This is the mechanism used for language switching — no extra package needed.
// ─────────────────────────────────────────────────────────────────────────────
class RestartWidget extends StatefulWidget {
  final Widget child;
  const RestartWidget({Key? key, required this.child}) : super(key: key);

  static void restartApp(BuildContext context) {
    context.findAncestorStateOfType<_RestartWidgetState>()?.restartApp();
  }

  @override
  State<RestartWidget> createState() => _RestartWidgetState();
}

class _RestartWidgetState extends State<RestartWidget> {
  Key _key = UniqueKey();

  Future<void> restartApp() async {
    // Reload the saved locale before rebuilding so all tr() calls are correct.
    await LanguageService().loadSavedLocale();
    setState(() => _key = UniqueKey());
  }

  @override
  Widget build(BuildContext context) =>
      KeyedSubtree(key: _key, child: widget.child);
}

// ─────────────────────────────────────────────────────────────────────────────
// Root app widget
// ─────────────────────────────────────────────────────────────────────────────
class ReactorApp extends StatefulWidget {
  const ReactorApp({Key? key}) : super(key: key);

  @override
  State<ReactorApp> createState() => _ReactorAppState();
}

class _ReactorAppState extends State<ReactorApp> {
  @override
  void initState() {
    super.initState();
    // Register the restart callback so LanguageService can trigger a full rebuild.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      LanguageService().registerRestartCallback(() async {
        await LanguageService().loadSavedLocale();
        if (mounted) RestartWidget.restartApp(context);
      });
    });
    LanguageService().currentLocale.addListener(_onLocaleChange);
  }

  @override
  void dispose() {
    LanguageService().currentLocale.removeListener(_onLocaleChange);
    super.dispose();
  }

  void _onLocaleChange() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reactor',
      debugShowCheckedModeBanner: false,
      locale: LanguageService().currentLocale.value,
      supportedLocales: const [
        Locale('en'),
        Locale('vi'),
        Locale('my'),
        Locale('th'),
        Locale('ms'),
      ],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AppRoot(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AppRoot: loads the persisted session on startup so a language-switch restart
// doesn't force the user to log in again.
// ─────────────────────────────────────────────────────────────────────────────
class AppRoot extends StatefulWidget {
  const AppRoot({Key? key}) : super(key: key);
  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  bool _loading = true;
  UserRole? role;
  String? username;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final s = await UserPrefsService().loadSession();
    if (s['role'] != null && s['username'] != null) {
      setState(() {
        role     = s['role'] == 'reactor' ? UserRole.reactor : UserRole.citizen;
        username = s['username'];
        _loading = false;
      });
    } else {
      setState(() => _loading = false);
    }
  }

  Future<void> _handleLogin(UserRole r, String u) async {
    await UserPrefsService().saveSession(
      role: r == UserRole.reactor ? 'reactor' : 'citizen',
      username: u,
    );
    setState(() { role = r; username = u; });
  }

  Future<void> _handleLogout() async {
    await UserPrefsService().clearSession();
    setState(() { role = null; username = null; });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (role == null) {
      return LoginView(onLogin: _handleLogin);
    } else if (role == UserRole.citizen) {
      return CitizenNavBar(
        onLogout: _handleLogout,
        onSwitchRole: () async {
          await UserPrefsService().saveSession(role: 'reactor', username: username ?? 'User');
          if (mounted) RestartWidget.restartApp(context);
        },
      );
    } else {
      return MainNavigation(
        onLogout: _handleLogout,
        onSwitchRole: () async {
          await UserPrefsService().saveSession(role: 'citizen', username: username ?? 'User');
          if (mounted) RestartWidget.restartApp(context);
        },
      );
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Reactor bottom navigation
// ─────────────────────────────────────────────────────────────────────────────
class MainNavigation extends StatefulWidget {
  final VoidCallback? onLogout;
  final VoidCallback? onSwitchRole;
  const MainNavigation({Key? key, this.onLogout, this.onSwitchRole}) : super(key: key);
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  List<Widget> get _pages => [
    HomeView(onSwitchRole: widget.onSwitchRole),
    MapView(),
    AIMatchView(),
    TrainingView(),
    CommunityHubView(),
  ];

  @override
  Widget build(BuildContext context) {
    final ls = LanguageService();
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: Colors.blue,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home),     label: ls.tr('nav_home')),
          BottomNavigationBarItem(icon: const Icon(Icons.map),      label: ls.tr('nav_map')),
          BottomNavigationBarItem(icon: const Icon(Icons.lightbulb),label: ls.tr('nav_ai_match')),
          BottomNavigationBarItem(icon: const Icon(Icons.school),   label: ls.tr('nav_training')),
          BottomNavigationBarItem(icon: const Icon(Icons.message),  label: ls.tr('nav_community')),
        ],
      ),
    );
  }
}
