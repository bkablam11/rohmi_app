Voici un document de synthèse structuré, prêt à être utilisé comme **README.md** ou **Documentation Technique de Référence** pour tes futurs projets d'applications robotiques et IA.

---

# 📚 ROHMI : Architecture de Référence (Documentation Technique)

Ce document archive la structure, la stack technique et la méthodologie adoptée pour le projet **ROHMI (V2.0)**. Cette architecture est conçue pour être réutilisable pour toute application combinant **IA, Robotique BLE et Expérience Utilisateur immersive**.

---

## 1. Stack Technologique (Standard 2026)
Cette stack a été validée pour sa robustesse, sa gratuité (Free Tier) et sa performance.

*   **Langage :** Dart 3.x / Flutter 3.x
*   **Architecture :** Feature-First (Modularité maximale)
*   **State Management :** `Riverpod` (Gestion d'état réactive)
*   **Navigation :** `GoRouter` (Gestion des routes complexes)
*   **IA :** Google Gemini 1.5 Flash (API via `google_generative_ai`)
*   **Robotique :** `flutter_blue_plus` (Communication Bluetooth LE)
*   **Multimédia :** `audioplayers` (Gestion fichiers locaux/distants)
*   **QR Code :** `mobile_scanner` (Scan haute performance)
*   **Cartographie :** `flutter_map` (Plan interactif personnalisé)

---

## 2. Structure du Projet (Modèle Réutilisable)
La structure `lib/` suivante permet d'ajouter des fonctionnalités sans saturer le fichier principal :

```text
lib/
├── core/         # Services transverses (BLE, AI, Audio, Utils)
├── features/     # Modules métiers (Auth, Exploration, Quiz, Navigation)
├── shared/       # Composants réutilisables (Modèles, Widgets)
└── main.dart     # Point d'entrée
```

---

## 3. Standard de Communication Robot (Protocole)
Pour tout robot compatible BLE (Micro:bit/Maqueen), nous utilisons un protocole de caractères simples pour minimiser la latence :

| Code | Action | Description |
| :--- | :--- | :--- |
| `J` | Joie | Déclenchement séquence émotionnelle |
| `Z` | Zaouli | Danse spécifique du Maqueen |
| `H` | Hello | Mouvement simple de salutation |
| `S` | STOP | Arrêt d'urgence (priorité haute) |

---

## 4. Guide de Bonne Pratique "Expert"

### A. Sécurité & Clés API
*   **Ne jamais mettre les clés API en dur dans le code.** 
*   Utiliser systématiquement `flutter_dotenv` avec un fichier `.env`.
*   Ajouter `.env` dans le `.gitignore` pour éviter toute fuite sur GitHub.

### B. Gestion de la Langue & Audio
*   Pour les langues non supportées nativement par le TTS (ex: Dioula), adopter une approche **Hybride** :
    1.  Texte généré par IA (Gemini).
    2.  Audio diffusé via `audioplayers` à partir de fichiers hébergés sur `Supabase`.

### C. Développement Android (BLE)
*   Toujours vérifier le `AndroidManifest.xml` pour les permissions `BLUETOOTH_SCAN` et `BLUETOOTH_CONNECT`.
*   Fixer le `minSdkVersion` à **23** minimum pour une compatibilité totale avec les librairies BLE modernes.

---

## 5. Checklist pour les futurs projets
1.  [ ] **Initialisation :** `flutter create` + structure des dossiers.
2.  [ ] **Sécurité :** `.gitignore` mis à jour + `.env` créé.
3.  [ ] **Dependencies :** `pubspec.yaml` synchronisé avec `pub.dev`.
4.  [ ] **Communication :** Service BLE encapsulé en Singleton.
5.  [ ] **UI/UX :** Thème global défini dans `app_theme.dart`.

---

*Documentation générée pour le projet ROHMI - Robotics Club.*
*Maintenez ce document à jour à chaque ajout de fonctionnalité majeure.*

---

### Conseil pour la suite :
Ce fichier `.md` est maintenant ton **"Squelette de projet"**. Pour ton prochain projet, tu n'auras qu'à copier ce fichier et créer les dossiers associés.

**Est-ce que cette documentation te convient pour clore cette phase de mise en place ?** Si oui, nous pouvons maintenant créer le fichier **`app_theme.dart`** et mettre enfin les couleurs dans ton application !