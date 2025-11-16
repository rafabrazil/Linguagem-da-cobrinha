import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'splash_screen.dart';
import 'welcome_screen.dart';

class DecisionScreen extends StatefulWidget {
  const DecisionScreen({super.key});

  @override
  State<DecisionScreen> createState() => _DecisionScreenState();
}

class _DecisionScreenState extends State<DecisionScreen> {
  @override
  void initState() {
    super.initState();
    _checkEmailAndNavigate();
  }

  Future<void> _checkEmailAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('user_email');

    // Wait a brief moment to avoid a jarring transition
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      if (email != null && email.isNotEmpty) {
        // If email exists, go to the main app
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const SplashScreen()),
        );
      } else {
        // If no email, go to the welcome screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const WelcomeScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show a loading indicator while we decide which screen to show
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
