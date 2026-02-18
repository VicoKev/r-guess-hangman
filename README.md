# 🎮 Jeux Console en R — Plus ou Moins & Pendu

Deux jeux classiques de console implémentés en **R**, avec une architecture modulaire et professionnelle.

## 📁 Structure du Projet

```
.
├── main.R                  # Point d'entrée de l'application
├── games/
│   ├── utils.R             # Fonctions utilitaires partagées
│   ├── plus_ou_moins.R     # Logique du jeu "Plus ou Moins"
│   └── pendu.R             # Logique du jeu "Le Pendu"
└── data/
    └── mots_pendu.txt      # Liste de mots pour le Pendu
```

## ⚙️ Prérequis

- **R** (version 4.x recommandée) installé sur votre machine.
- Aucun package externe requis (fonctions de base uniquement).

### Installation de R

```bash
# Ubuntu / Debian
sudo apt install r-base-core

# macOS (via Homebrew)
brew install r
```

## 🚀 Lancement

```bash
Rscript main.R
```

Un menu interactif s'affiche pour choisir le jeu.

## 🎲 Jeux Disponibles

### 1. Plus ou Moins

Devinez un nombre mystère généré aléatoirement.

| Difficulté | Plage    | Essais |
|------------|----------|--------|
| Facile     | 1 – 50   | 4      |
| Normal     | 1 – 100  | 6      |
| Difficile  | 1 – 500  | 8      |
| Expert     | 1 – 1000 | 10     |

- Feedback à chaque essai : **Plus (+)** ou **Moins (-)**.
- Option de rejouer après chaque partie.

### 2. Le Pendu

Devinez un mot caché lettre par lettre avant d'être "pendu".

- 📄 Mots chargés depuis `data/mots_pendu.txt`.
- 🎨 Dessin ASCII progressif à chaque erreur (6 erreurs max).
- ⚠️ Détection des lettres déjà proposées.
- Option de rejouer après chaque partie.

## 🏗️ Architecture

Le projet suit une **architecture modulaire** :

- **`utils.R`** : fonctions partagées (`clear_screen`, `print_header`, `get_valid_input`) pour éviter la duplication de code.
- **Chaque jeu** est encapsulé dans sa propre fonction (`play_plus_ou_moins()`, `play_pendu()`), avec gestion d'état via un environnement local (`new.env()`).
- **Séparation données / logique** : la liste de mots est externalisée dans un fichier texte.
- **Compatibilité** : gestion automatique du mode interactif (`readline`) et non-interactif (`readLines("stdin")`) pour fonctionner avec `Rscript`.

## 🔄 Version Python

Une version équivalente de ce projet existe en Python : [python-guess-hangman](https://github.com/VicoKev/python-guess-hangman)
