C'est une excellente base. Ton prototype AI Studio est très clair sur l'intention utilisateur. Maintenant, en tant qu'expert Flutter, je vais te donner la **"feuille de route industrielle"** pour transformer cela en une application robuste, évolutive et surtout **performante**.

Voici l'analyse technique point par point pour ROHMI V2.0.

---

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

### 2. Le TODO complet (Détaillé & Professionnel)

#### ÉTAPE 1 : Architecture & Fondations
- [ ] **1.1 Structure Feature-First** : Organiser par `features/` (auth, exploration, map, quiz, chat).
- [ ] **1.2 Gestion État (State Management)** : Installer **Riverpod**. C'est le standard pour éviter les bugs de reconstruction d'UI.
- [ ] **1.3 Configuration Supabase** : Créer le bucket "audios" (arborescence : `/dioula/zaouli.mp3`, `/fr/zaouli.mp3`).

#### ÉTAPE 2 : Service Robot & Capteurs
- [ ] **2.1 Service BLE** : Créer un Singleton `RobotManager`. Il doit gérer :
    - La reconnexion automatique si le robot sort de portée.
    - Une file d'attente de commandes (pour ne pas saturer le Bluetooth).
- [ ] **2.2 Firmware MicroPython** : Optimiser le code du Maqueen pour qu'il réponde en moins de 100ms aux codes (`J`, `Z`, `H`, `S`).

#### ÉTAPE 3 : Le Cœur IA & Multimédia (Le Griot)
- [ ] **3.1 Service Audio (Le sélecteur)** : Une classe `VoiceManager` qui décide : *Si langue == Dioula, `AudioPlayer.play(SupabaseUrl)` sinon `TextToSpeech.speak()`.
- [ ] **3.2 Intégration Gemini** : Créer un `ChatRepository` qui envoie les requêtes avec un système de "System Prompt" strict pour éviter les dérives.
- [ ] **3.3 Sécurisation** : Utiliser `flutter_dotenv` pour que personne ne puisse voler ta clé API Gemini.

#### ÉTAPE 4 : Interface & Expérience (Le Visuel)
- [ ] **4.1 Custom Painter** : Utiliser `CustomPainter` pour tracer les lignes de navigation sur la carte (plus fluide que des images statiques).
- [ ] **4.2 Navigation** : Implémenter une machine à état (State Machine) pour la séquence : `Exploration -> Navigation -> Scan -> Description -> Quiz`.
- [ ] **4.3 Animations** : Utiliser `Lottie` pour les animations du robot (les mascottes qui bougent sur l'écran).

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