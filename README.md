# RYZE — AI Life Transformation App

**Transform Your Every Day.**

RYZE is a Flutter starter project for a personal life-transformation app concept covering study, fitness, habits, productivity, and an AI-coach experience.

## Current project status

This repository contains the Flutter UI foundation recovered from the supplied source text: splash, onboarding, login/signup presentation, home dashboard, AI coach chat UI, adaptive planner UI, journey/achievements, profile, reusable cards, progress rings, and bottom navigation.

**Important:** This is currently a UI prototype/starter, not a production backend-connected app. Authentication and AI replies are presentation/demo flows. Firebase, real AI API integration, persistence, notifications, and additional life-transformation modules still need implementation. Do not put API keys or credentials in the app source.

## Requirements

- Flutter SDK (stable channel; Dart SDK 3.0 or newer)
- Android Studio / Android SDK for Android builds
- Xcode for iOS builds (macOS only)

Check your setup:

```bash
flutter doctor
```

## Run locally

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd ryze
flutter pub get
flutter run
```

If your repository folder has a different name, `cd` into that folder instead.

## Build Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`. Build output is intentionally excluded from Git.

## Push this project to GitHub

Create an **empty** repository on GitHub (do not initialize it with a README, license, or .gitignore), then run these commands from this project folder:

```bash
git init
git add .
git commit -m "Initial RYZE Flutter project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

Replace the remote URL with your own repository URL. Never commit passwords, API keys, Firebase service-account files, signing keys, or other secrets.

## Project structure

```text
ryze/
├── assets/
│   └── images/
├── lib/
│   ├── core/
│   ├── screens/
│   ├── widgets/
│   └── main.dart
├── .gitignore
├── pubspec.yaml
└── README.md
```

## Next development milestones

1. Run `flutter analyze` and fix any SDK-version compatibility warnings/errors.
2. Add persistent app state and real form validation.
3. Implement secure authentication and a database (for example Firebase or Supabase).
4. Add a backend-mediated AI coach integration; keep provider keys on the server.
5. Implement study, fitness, habits, wellness, and productivity modules with user-controlled data and privacy settings.
6. Add tests and CI before publishing.
