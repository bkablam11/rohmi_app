import 'package:flutter/material.dart';
import '../../features/exploration/exploration_screen.dart'; // Import tes futures pages
import '../../features/navigation/map_screen.dart';
import '../../features/chat_griot/chat_screen.dart'; // Renommé selon tes besoins
import '../../features/quiz/quiz_screen.dart';

class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _currentIndex = 0;

  // Liste des écrans correspondants aux onglets
  final List<Widget> _screens = [
    const ExplorationScreen(), // Index 0
    const MapScreen(), // Index 1
    const ChatScreen(), // Index 2
    const QuizScreen(), // Index 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack permet de garder l'état de chaque page (très important !)
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed, // Nécessaire pour + de 3 items
        selectedItemColor: const Color(0xFFFF7600), // Orange ROHMI
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.museum),
            label: 'Exploration',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Carte'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'ROHMI'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
        ],
      ),
    );
  }
}
