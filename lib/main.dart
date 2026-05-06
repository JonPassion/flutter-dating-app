import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dating_app/screens/auth_screen.dart';
import 'package:dating_app/screens/home_screen.dart';
import 'package:dating_app/screens/browse_screen.dart';
import 'package:dating_app/screens/matches_screen.dart';
import 'package:dating_app/screens/chat_screen.dart';
import 'package:dating_app/screens/profile_screen.dart';
import 'package:dating_app/services/api_service.dart';

void main() {
  runApp(const DatingApp());
}

class DatingApp extends StatelessWidget {
  const DatingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dating App',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const AuthScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/browse': (context) => const BrowseScreen(),
        '/matches': (context) => const MatchesScreen(),
        '/chat': (context) => const ChatScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
