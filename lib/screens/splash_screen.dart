import 'package:flutter/material.dart';

import 'dart:async'; 

import 'home_screen.dart'; 

class SplashScreen extends StatefulWidget {
  
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    
    _timer = Timer(
      const Duration(seconds: 3),
      _navigateToHome,
    );
  }

  @override
  void dispose() {
    _timer?.cancel(); 
    super.dispose();
  }

  void _navigateToHome() {
    // Navigator.pushReplacement "substitui" a tela atual pela nova.
    // Isso impede que o usuário aperte "Voltar" e caia na SplashScreen de novo.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) => const HomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            SizedBox(
              width: screenSize.width * 0.5, 
              child: Image.asset(
                'assets/images/logo_imc.png',
                fit: BoxFit.contain,
              ),
            ),
          
            const SizedBox(height: 20), 

            const Text(
              'Calculadora IMC',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}