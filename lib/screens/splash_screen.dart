import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  /// Check authentication state and navigate accordingly
  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    final authService = Provider.of<AuthService>(context, listen: false);
    
    // Navigate based on authentication state
    if (authService.isAuthenticated) {
      debugPrint('✅ User is authenticated, navigating to home');
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      debugPrint('ℹ️ User not authenticated, navigating to login');
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Theme.of(context).colorScheme.primary,
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
<<<<<<< HEAD
                Icon(Icons.spa, size: 96, color: Colors.white),
=======
                Icon(Icons.self_improvement, size: 96, color: Colors.white),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                SizedBox(height: 16),
                Text('MindEase',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('A Meditation & Yoga Companion',
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 32),
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}