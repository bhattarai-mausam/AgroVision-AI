import 'dart:async';
import 'package:flutter/material.dart';
import 'package:agrovisionai/pages/mainscreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startProgress();
  }

  void _startProgress() {
    Timer.periodic(const Duration(milliseconds: 15), (timer) {
      setState(() {
        _progress += 0.01;
      });

      if (_progress >= 1) {
        timer.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🌱 Logo
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.agriculture,
                size: 64,
                color: Color(0xFF2E7D32),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "AgroVision AI",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "AI Powered Crop Disease Detection",
              style: TextStyle(color: Colors.white70),
            ),

            Text(
              "Welcom to AgroVision AI!, Your ultimate solution for crop disease detection using cutting-edge AI technology.",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 20),
            ),

            //Text(
            //  "Loading... ${(_progress * 100).toInt()}%",
            //  style: const TextStyle(color: Colors.white70),
            // ),
            const SizedBox(height: 40),

            // 📊 Progress Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: _progress,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "${(_progress * 100).toInt()}%",
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
