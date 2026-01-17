import 'package:agrovisionai/pages/splashscreen.dart';
import 'package:flutter/material.dart';
import 'routes.dart';

void main() {
  runApp(const AgroVision());
}

class AgroVision extends StatelessWidget {
  const AgroVision({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: appRoutes,
    );
  }
}
