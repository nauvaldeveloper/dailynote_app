import 'dart:async';

import 'package:flutter/material.dart';

import 'home_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Pindah otomatis ke halaman utama setelah 2 detik
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: warna.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.menu_book_rounded, size: 96, color: warna.onPrimary),
            const SizedBox(height: 16),
            Text(
              'DailyNote',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: warna.onPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Catatan Harian Berbasis Cloud',
              style: TextStyle(color: warna.onPrimary),
            ),
            const SizedBox(height: 32),
            CircularProgressIndicator(color: warna.onPrimary),
          ],
        ),
      ),
    );
  }
}
