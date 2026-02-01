import 'package:flutter/material.dart';

enum UserRole { citizen, reactor }

typedef LoginCallback = void Function(UserRole role, String username);

class LoginView extends StatefulWidget {
  final LoginCallback onLogin;
  const LoginView({Key? key, required this.onLogin}) : super(key: key);
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String username = '';
  UserRole role = UserRole.citizen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Gradient header
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.indigo],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // App logo (safe to leave missing until you add assets/logo.png)
                    Image.asset(
                      'assets/logo.png',
                      height: 44,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                    const SizedBox(height: 8),
                    const Text('Reactor', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 26)),
                    const SizedBox(height: 6),
                    const Text('Welcome!', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text('Login as:', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 17),
                        Row(
                          children: [
                            ChoiceChip(
                              label: const Text('Citizen'),
                              selected: role == UserRole.citizen,
                              onSelected: (selected) => setState(() => role = UserRole.citizen),
                              selectedColor: Colors.blue,
                              labelStyle: TextStyle(color: role == UserRole.citizen ? Colors.white : Colors.black),
                            ),
                            const SizedBox(width: 11),
                            ChoiceChip(
                              label: const Text('Reactor'),
                              selected: role == UserRole.reactor,
                              onSelected: (selected) => setState(() => role = UserRole.reactor),
                              selectedColor: Colors.deepOrange,
                              labelStyle: TextStyle(color: role == UserRole.reactor ? Colors.white : Colors.black),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Username / Email / Phone',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (v) => setState(() => username = v),
                        ),
                        const SizedBox(height: 27),
                        ElevatedButton(
                          child: const Text('Sign In', style: TextStyle(fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: role == UserRole.reactor ? Colors.deepOrange : Colors.blue,
                            minimumSize: const Size.fromHeight(46),
                          ),
                          onPressed: username.trim().isEmpty
                              ? null
                              : () => widget.onLogin(role, username.trim()),
                        ),
                        const SizedBox(height: 17),
                        TextButton(
                          onPressed: () => widget.onLogin(UserRole.citizen, 'Guest'),
                          child: const Text('Continue as Guest (Map View Only)'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
