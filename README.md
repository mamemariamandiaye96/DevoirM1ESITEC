# Application Mobile Flutter — Architecture MVVM, API REST & Boutique
Projet réalisé dans le cadre du module de développement mobile Flutter (Master  MIAGE/GL ESITEC - Groupe Sup de Co Dakar).
# Objectifs du projet
Mettre en œuvre une architecture logicielle modulaire et maintenable sous Flutter intégrant :
- **Architecture MVVM & Gestion d'état** avec `Provider` (`ChangeNotifier`)
- **Consommation d'une API REST** (`JSONPlaceholder`) via le package `http`
- **Design Pattern Singleton** pour l'instance unique du service réseau (`ApiService`)
- **Navigation centralisée** avec passage d'arguments typés (`Routeur`)
- **Thématisation complète** supportant automatiquement les modes clair et sombre (`ThemePerso`)


---

## Architecture du Projet

Mon code source est organisé dans le dossier `lib/` selon le principe de séparation des responsabilités :

```text
lib/
├── main.dart                     # Point d'entrée, configuration MaterialApp et injection du Provider
├── components/
│   └── menu_drawer.dart          # Menu de navigation latéral réutilisable
├── models/
│   └── user_model.dart           # Modèle de données utilisateur et désérialisation JSON
├── pages/
│   ├── page_accueil.dart         # Écran principal : liste asynchrone des utilisateurs
│   ├── page_boutique.dart        # Écran boutique : carrousel promotionnel et grille d'articles
│   ├── page_compteur.dart        # Écran compteur interactif (gestion d'état locale avec setState)
│   └── page_details_profils.dart # Écran de détail d'un utilisateur sélectionné
├── services/
│   └── api_services.dart          # Service réseau HTTP implémentant le Singleton Pattern
├── utils/
│   ├── app_constants.dart        # Constantes globales de l'application
│   ├── routeur.dart              # Gestionnaire centralisé des routes nommées
│   └── theme_perso.dart          # Définition des thèmes Material 3 (Mode Clair & Mode Sombre)
└── viewmodels/
    └── user_viewmodel.dart       # Logique de présentation et gestion d'état (ChangeNotifier)
```

---

## Fonctionnalités Principales

### 1. Consommation d'API REST & Architecture MVVM
* **Singleton Pattern (`ApiService`) :** Garantit une instance unique du client HTTP dans toute l'application pour optimiser les ressources.
* **Modélisation (`UserModel`) :** Conversion sécurisée des réponses JSON (`fromJson`) et génération dynamique d'avatars.
* **Gestion des états (`UserViewModel`) :** Suivi complet du cycle de vie des requêtes asynchrones (`isLoading`, gestion des exceptions avec `try/catch`, affichage des erreurs et rafraîchissement).

### 2. Navigation Centralisée & Gestion de la Pile
* **Routes nommées (`Routeur`) :** Centralisation des chemins d'accès (`/`, `/compteur`, `/boutique`, `/profil`).
* **Gestion de la pile :** Utilisation de `Navigator.pushReplacementNamed` dans le `Drawer` pour éviter l'empilement infini des écrans principaux, et `Navigator.pushNamed` avec `arguments` pour accéder aux détails d'un profil tout en conservant le retour arrière.

### 3. Interfaces & Thèmes Adaptatifs
* **Thème dynamique (`ThemePerso`) :** Support automatique du thème système (`ThemeMode.system`) avec palettes de couleurs et typographies personnalisées pour les modes **Clair** et **Sombre**.
* **Écran Boutique :** Combinaison d'un carrousel interactif (`PageView.builder` avec indicateurs de page) et d'une grille défilante d'articles (`GridView.builder`).
* **Écran Compteur :** Illustration de la gestion d'état locale via `StatefulWidget` et `setState()`.

---
---

## Difficultés Rencontrées et Solutions Apportées

1. **Affichage des images distantes sur Flutter Web (`Failed to detect image file format` / blocage CORS) :**
   * *Problème :* Lors de l'exécution sur navigateur (Microsoft Edge), les URLs génériques de placeholders renvoyaient soit une page HTML (erreur de format d'image), soit étaient bloquées par la politique de sécurité CORS du moteur de rendu Web.
   * *Solution :* Utilisation d'URLs directes pointant vers des fichiers images valides et compatibles CORS, combinée à l'ajout d'un `errorBuilder` sur les widgets `Image.network` pour garantir un affichage de secours propre en cas de latence réseau.

2. **Délai d'attachement du débogueur sous Microsoft Edge (`about:blank`) :**
   * *Problème :* Le lancement direct avec `flutter run -d edge` pouvait figer la fenêtre du navigateur sur `about:blank`.
   * *Solution :* Utilisation du serveur de développement local (`flutter run -d web-server --web-port 8080`) permettant un démarrage rapide et un rechargement à chaud (*Hot Restart*) fluide.


## Prérequis et Installation

1. **Cloner le dépôt :**
   ```bash
   git clone https://github.com/mamemariamandiaye96/DevoirM1ESITEC
   cd app_api_rest_boutique
   ```

2. **Installer les dépendances :**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application :**
   ```bash
   flutter run
   ```

---

## Packages Utilisés
* [`http`](https://pub.dev) : Exécution des requêtes réseau REST (`GET`).
* [`provider`](https://pub.dev) : Gestion d'état et liaison entre le `ViewModel` et les vues.
