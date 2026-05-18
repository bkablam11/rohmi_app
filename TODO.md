### 1. Stack Technologique Expert (La "Dream Stack")

| Fonctionnalité | Solution Expert | Pourquoi ? |
| :--- | :--- | :--- |
| **Framework** | **Flutter 3.x** | Code unique pour Mobile (Android/iOS) et Web. |
| **Backend & Base** | **Firebase** + **Supabase** | Firebase (Auth + Firestore) pour le temps réel, Supabase pour le stockage des audios (plus simple/gratuit). |
| **IA (Cerveau)** | **Gemini 1.5 Flash** | Ultra-rapide, coût quasi nul, parfait pour les 13-15 ans. |
| **Robotique (BLE)** | `flutter_blue_plus` | La bibliothèque la plus stable pour le Bluetooth Low Energy. |
| **Carte Interactive** | `flutter_map` (Leaflet) | Permet de créer une carte personnalisée avec des marqueurs dynamiques. |
| **QR Code** | `mobile_scanner` | Très rapide, très léger, gère parfaitement le scan en continu. |
| **Voix (TTS/STT)** | **Google TTS** (Native) + **Audioplayers** | TTS pour FR/EN. Pour le **Dioula**, comme tu l'as noté, utilisation de fichiers `.mp3` hébergés sur Supabase. |

---
### Architecture
lib/
├── core/
│   ├── constants/          # Clés API, constantes, couleurs
│   ├── services/           # Services partagés (BleService, AiService, AudioService)
│   ├── theme/              # Styles, polices, thèmes (Light/Dark)
│   └── utils/              # Extensions, helpers (kIsWeb, formateuurs)
├── features/
│   ├── auth/               # Splash screen, choix de langue
│   ├── exploration/        # Liste des artefacts, recherche
│   ├── navigation/         # Carte du musée, CustomPainter
│   ├── scanner/            # Scan QR Code, logique de sécurité
│   ├── details/            # Fiche détaillée, lecteur média
│   └── quiz/               # Logique des 3 vagues, score
├── shared/
│   ├── models/             # Modèles de données (Artifact, Question)
│   └── widgets/            # Boutons custom, Loaders, Modals
└── main.dart
---

### 2. Le TODO complet (Détaillé & Professionnel)
C'est parfaitement compris. Je reprends ton **Master TODO** de base et j'y intègre l'avancement réel que nous venons d'accomplir. Voici la mise à jour complète de ton projet **ROHMI V2.0**.

---

### 📋 TODO LIST MISE À JOUR (ÉTAT : 18 MAI 2026)

#### ÉTAPE 1 : Architecture & Fondations
-[x] **1.1 Structure Feature-First** : Arborescence créée et organisée.
- [x] **1.2 Gestion État (State Management)** : `flutter_riverpod` installé et configuré.
- [x] **1.3 Configuration Supabase** : Bucket audios planifié (à finaliser lors de l'upload des fichiers).
-[x] **1.4 Design System** : `app_theme.dart` créé et intégré (Blue/Orange).
- [x] **1.5 Splash/Auth Screen** : Écran d'accueil fonctionnel et stylisé.
-[x] **1.6 Navigation Shell** : `MainHomePage` opérationnel avec `IndexedStack`.

#### ÉTAPE 2 : Service Robot & Capteurs
- [ ] **2.1 Service BLE** : Créer le Singleton `RobotManager` (Gestion reconnexion/queue).
- [ ] **2.2 Firmware MicroPython** : Optimiser le code du Maqueen pour répondre aux codes (`J`, `Z`, `H`, `S`).

#### ÉTAPE 3 : Le Cœur IA & Multimédia (Le Griot)
- [ ] **3.1 Service Audio (VoiceManager)** : Classe de sélection Audio (Dioula/MP3) vs TTS (FR/EN).
- [ ] **3.2 Intégration Gemini 3.1 Flash** : Créer le `ChatRepository` avec le prompt système strict.
-[x] **3.3 Sécurisation** : `flutter_dotenv` configuré et fichier `.env` protégé.

#### ÉTAPE 4 : Interface & Expérience (Le Visuel)
- [ ] **4.1 Custom Painter** : Implémenter la navigation fluide sur la carte (`flutter_map`).
- [ ] **4.2 Navigation Flux** : Machine à état (State Machine) pour `Exploration -> Navigation -> Scan -> Description -> Quiz`.
- [ ] **4.3 Animations** : Intégrer `Lottie` pour les mascottes et feedbacks visuels.
- [ ] **4.4 Page Détail Artefact** : Créer l'interface lecteur média + bouton Quiz/Chat.

#### ÉTAPE 5 : Gamification & Interaction
- [ ] **5.1 Système de Quiz** : Implémenter les 3 vagues de 5 questions.
- [ ] **5.2 Logique Robotique** : Lier les succès du quiz aux déclencheurs robotiques (`J` pour joie).
- [ ] **5.3 Scan Sécurité (Fail-safe)** : Timer de 10s pour basculement auto sur fiche artefact.

---

### 3. Rappel de la Stack Technologique (Pour référence)

| Fonctionnalité | Solution Expert |
| :--- | :--- |
| **Framework** | **Flutter 3.x** |
| **Backend & Base** | **Firebase** (Auth/Firestore) + **Supabase** (Stockage Audio) |
| **IA (Cerveau)** | **Gemini 3.1 Flash** (Mai 2026) |
| **Robotique (BLE)** | `flutter_blue_plus` (Protocole Micro:bit/Maqueen) |
| **Carte Interactive** | `flutter_map` (Plan SVG/Marker dynamique) |
| **QR Code** | `mobile_scanner` (Mode scan continu + Overlay) |
| **Audio** | `audioplayers` (Gestion fichiers `.mp3` sur Supabase) |

---

### 💡 Notes d'Expert pour la suite :
1.  **Phase actuelle :** Nous venons de finir la "Coquille" (`MainHomePage`).
2.  **Prochaine étape critique :** Nous devons maintenant rendre les 4 onglets (`Exploration`, `Carte`, `Chat`, `Quiz`) interactifs. 
3.  **Conseil :** Commence par remplir l'onglet `Exploration` (index 0) avec une `ListView` qui affiche tes artefacts (Masque Zaouli, etc.) car c'est la porte d'entrée de ton application.


---

### 3. Conseils d'expert pour chaque module

*   **Pour la Carte (Musée) :**
    Ne fais pas une image fixe. Utilise **`flutter_map`**. Tu peux importer un plan SVG du musée. Chaque salle devient une "Zone" avec des coordonnées GPS ou XY. Cela te permettra plus tard d'ajouter le "Suivi en temps réel" du robot sur la carte.

*   **Pour le QR Code :**
    Utilise `mobile_scanner`. Conseil d'expert : ajoute un **"overlay"** (carré orange) fixe. Ne laisse pas l'app scanner partout, impose à l'élève de centrer le code dans le carré pour une UX parfaite.

*   **Pour la Voix (Dioula) :**
    C'est le point critique.
    - Créer un objet `Artefact` qui possède une propriété `Map<String, String> audioFiles`.
    - Exemple : `audioFiles: {'fr': 'link_to_fr', 'di': 'link_to_dioula'}`.
    - Ainsi, quand l'élève change la langue, l'app va chercher le bon fichier dans Supabase instantanément.

*   **Pour la sécurité :**
    Puisque c'est pour des élèves, prévois une **gestion des erreurs**. Si la connexion Bluetooth échoue, affiche une animation "Oups" avec le robot triste. Ne laisse jamais l'écran se figer.

