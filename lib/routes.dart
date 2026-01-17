import 'package:agrovisionai/pages/chatscreen.dart';
import 'package:agrovisionai/pages/historyscreen.dart';
import 'package:agrovisionai/pages/profilescreen.dart';
import 'package:flutter/material.dart';
import 'package:agrovisionai/pages/homepage.dart';
import 'package:agrovisionai/pages/scanscreen.dart';

class AppRoutes {
  static const String home = '/home';
  static const String chat = '/chat';
  static const String scan = '/scan';
  static const String history = '/history';
  static const String profile = '/profile';
}

final Map<String, WidgetBuilder> appRoutes = {
  AppRoutes.home: (context) => const HomeScreen(),
  AppRoutes.chat: (context) => const ChatScreen(),
  AppRoutes.scan: (context) => const ScanScreen(),
  AppRoutes.history: (context) => const HistoryScreen(),
  AppRoutes.profile: (context) => const ProfileScreen(),
};
