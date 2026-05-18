import 'package:flutter/material.dart';
import '../../shared/models/artifact_model.dart';
import '../details/details_screen.dart'; // On le créera juste après

class ExplorationScreen extends StatefulWidget {
  const ExplorationScreen({super.key});
  @override
  State<ExplorationScreen> createState() => _ExplorationScreenState();
}

class _ExplorationScreenState extends State<ExplorationScreen> {
  String _searchQuery = ""; // Pour la barre de recherche
  String _selectedRoom = "Tous"; // Filtre par défaut
  final List<String> _rooms = [
    "Tous",
    "Salle A",
    "Salle B",
    "Salle C",
    "Salle D",
  ];

  // Simulation de données (on remplacera plus tard par Supabase/Firestore)
  final List<Artifact> _allArtefacts = [
    Artifact(
      id: 'zaouli',
      name: 'Masque Zaouli',
      room: 'Salle A',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'poids_akan',
      name: 'Poids Akan (Pesée Or)',
      room: 'Salle B',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'pagne_kita',
      name: 'Pagne Kita traditionnel',
      room: 'Salle C',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'masque_dan',
      name: 'Masque Dan (Masque-Singe)',
      room: 'Salle A',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'statue_baoule',
      name: 'Statue Baoulé (Blolo Bla)',
      room: 'Salle D',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'tambour_parlant',
      name: 'Tambour Parlant (Djembé)',
      room: 'Salle C',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'masque_senoufo',
      name: 'Masque Sénoufo (Kpelie)',
      room: 'Salle A',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'bijoux_or',
      name: 'Parure royale en or',
      room: 'Salle B',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'ceramique_afro',
      name: 'Céramique ancienne',
      room: 'Salle D',
      imagePath: 'assets/images/logo.png',
    ),
    Artifact(
      id: 'sculpture_ivoire',
      name: 'Sculpture sur Ivoire',
      room: 'Salle B',
      imagePath: 'assets/images/logo.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Logique de filtrage combinée : Recherche + Salle
    final filtered = _allArtefacts.where((a) {
      final matchesSearch = a.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesRoom = (_selectedRoom == "Tous" || a.room == _selectedRoom);
      return matchesSearch && matchesRoom;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Exploration")),
      body: Column(
        children: [
          // 1. Barre de recherche
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: "Chercher un trésor...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 2. Filtres par salle
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: _rooms
                  .map(
                    (room) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Text(room),
                        selected: _selectedRoom == room,
                        onSelected: (_) => setState(() => _selectedRoom = room),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          // 3. Grille d'artefacts
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                return _buildArtifactTile(context, filtered[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArtifactTile(BuildContext context, Artifact art) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailsScreen(artifactId: art.id)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          children: [
            Expanded(
              child: Icon(
                Icons.museum,
                size: 40,
                color: Theme.of(context).primaryColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                art.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
