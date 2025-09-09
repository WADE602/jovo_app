
import 'package:flutter/material.dart';
import 'package:test2jovo/signup_page.dart';
import 'login_page.dart';

class PageDaccueil extends StatefulWidget {
  const PageDaccueil({super.key});

  @override
  State<PageDaccueil> createState() => _PageDaccueilState();
}

class _PageDaccueilState extends State<PageDaccueil> {
  double _opacityAppBar = 0.0;
  double _opacityBodyText = 0.0;
  double _opacityButtons = 0.0;

  @override
  void initState() {
    super.initState();
    // Animation du texte AppBar
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _opacityAppBar = 1.0;
      });
    });
    // Animation du texte Body
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        _opacityBodyText = 1.0;
      });
    });
    // Animation des boutons
    Future.delayed(const Duration(milliseconds: 1300), () {
      setState(() {
        _opacityButtons = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AnimatedOpacity(
          opacity: _opacityAppBar,
          duration: const Duration(seconds: 1),
          child: const Text(
            "Bienvenue sur JOVO",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Container(
        // IMAGE EN ARRIÈRE-PLAN
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/poulet.JPG"), // ton image
            fit: BoxFit.cover, // prend tout l’espace
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TEXTE
              AnimatedOpacity(
                opacity: _opacityBodyText,
                duration: const Duration(seconds: 1),
                child: const Text(
                  "Commençons par votre identification !!",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // pour être lisible sur l’image
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),

              // BOUTONS
              AnimatedOpacity(
                opacity: _opacityButtons,
                duration: const Duration(seconds: 1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo, // bouton visible
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginPage()),
                        );
                      },
                      child: const Text("Se connecter", style: TextStyle(color: Colors.black87),),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SignUpPage()),
                        );
                      },
                      child: const Text("S'inscrire", style: TextStyle(color: Colors.black87),),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
