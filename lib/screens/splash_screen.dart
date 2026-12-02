import 'package:flutter/material.dart';
import 'menu_screen.dart'; // Menü ekranına yönlendirecek

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MenuScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD2A6), // Açık turuncu arkaplan
      body: Center(
        child: Image.asset(
          'lib/assets/icons/logo.png', // 🔥 Logoyu buraya koyacağız (senin gönderdiğin logo)
          width: 375,
          height: 375,
        ),
      ),
    );
  }
}
