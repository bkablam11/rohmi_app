import 'package:flutter/material.dart';
import 'package:rohmi_app/features/navigation/main_home_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00A8FF), // Ton bleu ROHMI
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(), // Pousse tout vers le bas
            // Animation simple du robot (pour le côté vivant)
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0.8, end: 1.0),
              duration: const Duration(seconds: 2),
              curve: Curves.elasticOut,
              builder: (context, double value, child) =>
                  Transform.scale(scale: value, child: child),
              child: const Icon(
                Icons.smart_toy,
                size: 120,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "ROHMI",
              style: TextStyle(
                fontSize: 50,
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Text(
                "TON GUIDE EXPLORER !\nDécouvre les trésors de Côte d'Ivoire !",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
            ),

            // --- SECTION LANGUES ---
            _buildLanguageSelector(),

            const Spacer(),

            // Le Bouton Orange Stylisé
            Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7600),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 10,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MainHomePage(),
                    ),
                  );
                },
                child: const Text(
                  "COMMENCER LE VOYAGE",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Petit widget interne pour garder le code propre
Widget _buildLanguageSelector() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: ['FR', 'EN', 'DI'].map((lang) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [const BoxShadow(color: Colors.black26, blurRadius: 5)],
        ),
        child: Text(
          lang,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF00A8FF),
          ),
        ),
      );
    }).toList(),
  );
}
