import 'package:flutter/material.dart';
import 'package:test2jovo/page_accueil.dart'; // Assure-toi que ce fichier expose bien class PageDaccueil

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // ✅ Lancer l’animation du texte ou de l'image
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _opacity = 1.0;
      });
    });

    // ✅ Redirection automatique après 3 secondes
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const PageDaccueil()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 2),
          opacity: _opacity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Pour afficher le texte "jovo"
              const Text(
                'JOVO',
                style: TextStyle(
                  fontSize: 150,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // ✅ Si tu veux utiliser une image à la place, remplace le Text par :
              // Image.asset('assets/logo.png', width: 200, height: 200),

              const SizedBox(height: 10),
              const Text(
                'delivery',
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
