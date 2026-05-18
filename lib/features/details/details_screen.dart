import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final String artifactId;
  const DetailsScreen({super.key, required this.artifactId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Détail : $artifactId")),
      body: Center(child: Text("Fiche de l'artefact : $artifactId")),
    );
  }
}
