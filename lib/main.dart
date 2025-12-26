import 'package:bloc_with_supabase/feature/home/screen/home_screen.dart';
import 'package:bloc_with_supabase/feature/register/screen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://nxitifcvlifsamzzksbt.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im54aXRpZmN2bGlmc2Ftenprc2J0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwMTEzOTMsImV4cCI6MjA3NzU4NzM5M30.K_jf2dK3-QTF326WjAprRz2Eqrm6Dv29rEmuBBV1Wng',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: _getInitialScreen(),
    );
  }

  Widget _getInitialScreen() {
    // Check if user is already logged in
    final session = Supabase.instance.client.auth.currentSession;
    if (session != null) {
      return const HomeScreen();
    }
    return const RegisterScreen();
  }
}
