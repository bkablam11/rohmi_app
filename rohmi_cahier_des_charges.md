# 🏛️ CAHIER DES CHARGES TECHNIQUE, FONCTIONNEL ET PÉDAGOGIQUE

**PROJET :** ROHMI (Raconteur Officiel des Histoires des Musées Ivoiriens)  
**ÉQUIPE :** ROBOTICS CLUB (Élèves de 13 à 15 ans)  
**CADRE :** Compétition de Robotique / Innovation Technologique (Saison FIRST AGE - Découverte de l'Histoire & Archéologie)  
**DATE :** Avril 2026  

---

## 1. PRÉSENTATION DU PROJET & PROBLÉMATIQUE

### 1.1 Le Constat (L'approche Design Thinking)
*(Ici, l'équipe s'est réunie autour du tableau blanc pour définir le problème - cf. photos des croquis).*

Dans les musées ivoiriens, les guides touristiques sont débordés face aux grands groupes. Conséquence : les visites sont parfois écourtées, et les enfants décrochent vite face à des explications trop "adultes". De plus, la barrière de la langue (pour les touristes étrangers ou locaux ne parlant que le Dioula) et le manque d'accessibilité (malentendants) freinent la transmission de notre patrimoine. Enfin, la curiosité des enfants les pousse souvent à s'approcher trop près des vitrines millénaires.

### 1.2 La Solution : Le Système Hybride "ROHMI"
ROHMI est un **système interactif**. Il connecte :
1. **Un Robot Guide Physique (LEGO SPIKE Prime) :** Il capte l'attention, pointe les œuvres et exprime des émotions.
2. **Une Application Mobile Android (MIT App Inventor) :** Le cerveau intelligent qui écoute le visiteur, analyse ses requêtes via l'IA, et commande le robot.

### 1.3 Objectifs
* **Soulager** le personnel humain en gérant les questions fréquentes.
* **Protéger** les œuvres en focalisant l'attention sur le robot et le smartphone.
* **Inclure** tous les publics (Langues locales comme le Dioula, sous-titrage, adaptation enfant/adulte).

---

## 2. APPROCHE PÉDAGOGIQUE (Pour les 13-15 ans)

Ce projet est conçu pour être entièrement réalisable par des collégiens/lycéens grâce à des outils de **programmation visuelle (blocs)** tout en abordant des concepts d'ingénieurs :
* **Algorithmique & Logique :** Gérer les conditions (Si l'IA répond X, alors le robot fait Y).
* **Ingénierie Mécanique :** Construire une base roulante stable et des bras articulés avec LEGO Technic.
* **IA & Prompt Engineering :** Comprendre comment "brider" une IA (Système RAG) pour qu'elle ne dise pas de bêtises historiques.
* **UI/UX Design :** Penser à l'utilisateur final (gros boutons pour les enfants, couleurs sobres pour les adultes).

---

## 3. ARCHITECTURE MATÉRIELLE : LE ROBOT LEGO SPIKE

Pour des raisons de pièces disponibles, l'équipe a adapté le modèle à chenilles initial pour créer un **humanoïde sur base roulante**.

![Robot LEGO SPIKE - Prototype](rohmi_robot_physique.png)
*(Légende : Le robot ROHMI utilise la base motrice standard LEGO SPIKE couplée à un buste humanoïde).*

* **Le Cerveau local :** Hub LEGO SPIKE Prime (reçoit les ordres Bluetooth).
* **Le Visage :** Capteur à ultrasons (représente les yeux) et Matrice LED du Hub (bouche/sourire).
* **Le Membres :** 2 moteurs moyens pour animer les bras (dire bonjour, pointer une œuvre).
* **La Base de déplacement :** 2 grands moteurs connectés aux grandes roues.

---

## 4. ARCHITECTURE LOGICIELLE : L'APP MIT APP INVENTOR

L'application est le cœur de ROHMI. Elle a été prototypée sur MIT App Inventor.

### 4.1 Interface Utilisateur (UX/UI)

L'interface a été conçue pour être intuitive et immersive. Voici les différentes étapes de l'expérience utilisateur :

| Écran | Description |
| :--- | :--- |
| ![Logo](rohmi_ui_01_logo.png) | **Lancement** : Identité visuelle du projet. |
| ![Accueil](rohmi_ui_02_accueil.png) | **Accueil** : Choix du mode et démarrage. |
| ![Sélection](rohmi_ui_03_selection_artefact.png) | **Exploration** : Choix des artefacts à découvrir. |
| ![Carte](rohmi_ui_04_carte_musee.png) | **Géolocalisation** : Se repérer dans les salles du musée. |
| ![Scanner](rohmi_ui_05_scanner_qr.png) | **Interaction** : Scan QR pour obtenir plus d'infos. |
| ![Infos](rohmi_ui_06_description_artefact.png) | **Savoir** : Fiche détaillée de l'artefact. |
| ![Chat](rohmi_ui_07_interaction_ia.png) | **IA Dialogue** : Poser des questions librement à ROHMI. |

* **Mode "Enfant" :** Couleurs vives, mascottes, contes.
* **Mode "Adulte" :** Interface sobre, détails historiques précis.

### 4.2 L'Intelligence Artificielle (Le Chatbot)
L'application utilise les composants natifs de l'IA (Experimental) d'App Inventor :
![Blocs de Code App Inventor](lien_vers_ta_capture_des_blocs_code.png)
1. **Écoute :** L'utilisateur clique sur "PARLER" ➔ Le composant `SpeechRecognizer` convertit la voix en texte.
2. **Analyse IA :** Le texte est envoyé au composant `ChatBot`. **Contrainte RAG :** Le prompt demande à l'IA de chercher *uniquement* dans la base de données du musée.
3. **Réponse :** Le bloc `ChatBot.GotResponse` récupère le texte, l'affiche sur l'écran (sous-titres) et le lit à voix haute via `TextToSpeech`.

### 4.3 Système d'Identification Hybride (Dual-Path & Fail-safe)

Pour garantir une expérience sans blocage, ROHMI utilise un système intelligent de validation :

1. **Le Flux "J'Y SUIS !" :** 
   - Après la navigation, ce bouton ouvre l'**Interface de Scan Caméra**.
   - **Visuel :** Interface immersive (coins orange, viseur laser, ligne de scan animée).
   - **Validation :** L'enfant scanne le code pour confirmer sa position.

2. **Sécurité de Flux (La règle des 10 secondes) :**
   - Si l'enfant ne parvient pas à scanner après **10 secondes** (mauvaise lumière, reflet), ROHMI intervient automatiquement.
   - **Message Audio :** *"Je n'ai pas réussi à lire le code, mais pas de souci ! Voici l'histoire que tu cherchais."*
   - **Action :** Passage automatique à la fiche de l'objet pour éviter toute frustration.

3. **Scan de Secours (Accès Direct) :**
   - Un bouton QR Code permanent sur la page d'exploration permet de scanner n'importe quel objet sans recherche préalable.

---

## 4.4 Gamification : Le Quiz par Vagues

Pour maintenir l'engagement des enfants, le quiz est structuré en **3 vagues de 5 questions** chacune.
*   **Logique de progression :**
    1.  L'enfant répond à la **Vague 1** (5 questions).
    2.  À la fin de la 5ème question, ROHMI affiche le score et demande : *"Veux-tu continuer l'aventure avec 5 nouvelles questions ?"*.
    3.  **Si OUI :** Chargement de la **Vague 2**.
    4.  **Si NON :** Retour à l'écran d'accueil avec un message de félicitations.
*   **Récompense :** Si l'enfant termine les 15 questions, le robot déclenche une "Danse de la Victoire" (Code `Z`).

---

## 5. LA COMMUNICATION "APP ➔ ROBOT" (PROTOCOLE)

Pour une communication fiable, nous utilisons un tableau de commandes précis. Chaque caractère envoyé déclenche une action spécifique sur le Hub LEGO.

| Code | Action du Robot | Durée / Condition |
| :--- | :--- | :--- |
| **`J`** | **Joie** : Allume un sourire + Bras en l'air. | 3 secondes |
| **`Z`** | **Zaouli** : Danse rapide des pieds (moteurs base). | 5 secondes |
| **`H`** | **Hello** : Agite le bras droit. | 2 cycles |
| **`T`** | **Thinking** : Affiche des points sur la matrice (IA réfléchit). | Tant que l'IA cherche |
| **`G`** | **Gauche** : Rotation 90° à gauche. | Action moteur |
| **`D`** | **Droite** : Rotation 90° à droite. | Action moteur |
| **`S`** | **STOP** : Arrêt immédiat de tous les moteurs. | Immédiat |

## 6. SÉCURITÉ ET PROTECTION (ANTI-COLLISION)

La sécurité est notre priorité absolue dans un musée rempli d'objets fragiles et d'enfants.
*   **Priorité 0 (Matérielle) :** Le capteur à ultrasons scanne en permanence l'espace devant le robot (Port E).
*   **Logique de Sécurité :**
    ```python
    SI distance < 15 cm :
        Envoyer Commande "S" (STOP)
        Afficher "!" sur le Hub
        Émettre un bip d'alerte
    ```
*   **Protection des Œuvres :** Le robot est programmé pour rester à une distance de sécurité de **1 mètre** des vitrines.

---

## 7. IMPACTS ET LIEN AVEC LE THÈME "FIRST AGE"

Le projet s'appuie sur une recherche réelle sur le terrain (voir le fichier `rohmi_interviews_experts.md`) et une base de données culturelle fiable (voir `rohmi_base_donnees_culturelle.txt`).

---


## 8. CARNET DE BORD ET ÉTAPES DE DÉVELOPPEMENT (TODO)

Voici le suivi de la réalisation du projet, étape par étape, avec les captures d'écran du prototype en cours de développement.

### 🎯 OBJECTIF : LE CERVEAU (Application MIT App Inventor)

#### 8.1 Structure de l'Interface (UI)
*But : Créer une interface multi-écrans fluide.*

| Tâche | Aperçu du Prototype |
| :--- | :--- |
| **01. Gestion des écrans** : Création des arrangements verticaux. | ![Interface](rohmi_dev_app_01_interface.png) |
| **02. Écran d'Exploration** : Galerie des artefacts ivoiriens. | ![Exploration](rohmi_dev_app_02_exploration.png) |
| **03. Écran de Navigation** : Plan interactif du musée. | ![Carte](rohmi_dev_app_03_carte.png) |
| **04. Interface de Scan** : Viseur immersif pour la validation. | ![Scanner QR](rohmi_dev_app_04_scanner_qr_code.png) |

#### 8.2 Base de Données et IA
*But : Rendre le robot intelligent et informatif.*

| Tâche | Aperçu du Prototype |
| :--- | :--- |
| **05. Fiche Détail** : Description, histoire et sous-titres. | ![Description](rohmi_dev_app_05_description.png) |
| **09. Réponse IA** : Traitement des questions libres du visiteur. | ![IA](rohmi_dev_app_09_ia_reponse.png) |

#### 8.3 Gamification (Le Quiz)
*But : Apprendre en s'amusant.*

| Tâche | Aperçu du Prototype |
| :--- | :--- |
| **06. Menu Quiz** : Lancement du défi thématique. | ![Quiz Main](rohmi_dev_app_06_quiz_main.png) |
| **07. Questionnaire** : Questions sur le patrimoine (vagues de 5). | ![Quiz Question](rohmi_dev_app_07_quiz_question.png) |
| **08. Résultat** : Score final et récompense de victoire. | ![Quiz Fin](rohmi_dev_app_08_quiz_fin.png) |

---

# 🚀 10. AMÉLIORATIONS & ÉVOLUTIONS FUTURES (V2.0)

## 🛠️ AMÉLIORATIONS TECHNIQUES
- **Reconnaissance d'image (Vision ML) :** Remplacer le bouton "Scanner QR" par l'extension MIT `PersonalImageClassifier` pour que le téléphone reconnaisse l'œuvre juste en la regardant avec la caméra (Garder le QR Code uniquement en secours).
- **Multilinguisme :** Ajouter un menu déroulant pour traduire l'application en langues locales (Dioula, etc.) ou internationales (Anglais, etc).
- **Installation Tout-Terrain :** Utiliser des roues plus grandes et des suspensions LEGO Technic pour les musées avec des sols irréguliers ou en extérieur.

## 🌟 ÉVOLUTIONS MAJEURES (Séquençage)

### 1. Navigation Autonome
*But : Transformer ROHMI en un guide physique qui se déplace seul.*
- **Technologie :** Utiliser les capteurs de couleur du robot (Color Sensor) pour qu'il suive une ligne au sol (maillage de lignes noires).
- **Fonctionnement :** Une fois l'œuvre choisie, le robot suit le chemin tracé au sol jusqu'à la vitrine correspondante.

### 2. Accessibilité & Avatar 3D
*But : Rendre la culture ivoirienne accessible à tous.*
- **Technologie :** Intégrer un avatar animé sur l'application mobile.
- **Fonctionnement :** L'avatar traduit en temps réel l'histoire racontée par ROHMI en Langue des Signes (LSI) pour les personnes sourdes. 

### 3. Gamification (Quêtes Interactives)
*But : Rendre la visite inoubliable pour les plus jeunes.*
- **Concept :** Ajouter un système de "Chasse au Trésor" dans le Mode Enfant.
- **Fonctionnement :** L'utilisateur doit scanner 3 œuvres spécifiques pour débloquer un badge virtuel "Petit Archéologue" et une danse spéciale de victoire du robot SPIKE.

---
*Projet ROHMI - Robotics Club*

*Ce projet a été conçu avec passion par le Robotics Club, fusionnant l'histoire ancestrale de la Côte d'Ivoire avec la technologie de demain.*