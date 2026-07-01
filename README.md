# Activité 5 — Gestion des rédacteurs

Application Flutter de gestion des rédacteurs pour le magazine **Magazine Infos**, développée dans le cadre du programme **D-CLIC DEVMOBILE@2026**.

## Fonctionnalités

- Ajouter un rédacteur (nom, prénom, email)
- Afficher la liste des rédacteurs enregistrés
- Modifier les informations d'un rédacteur
- Supprimer un rédacteur après confirmation
- Chargement automatique des données au démarrage

## Stack technique

- **Flutter** — framework UI
- **sqflite** — base de données locale SQLite
- **Dart** — langage de programmation

## Démarrage

```bash
flutter pub get
flutter run
```

## Structure du projet

```
lib/
  main.dart
  modele/
    redacteur.dart
  services/
    database_manager.dart
  views/
    redacteur_interface.dart
```
