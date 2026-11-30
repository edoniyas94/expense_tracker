# Expense Tracker

A Flutter expense tracker with email and Google sign-in, and per-user cloud storage with Firebase.

## Features

- Sign up, log in, log out, and password reset (Firebase Auth)
- Google sign-in
- Add, view, search, filter, and swipe-to-delete transactions (Cloud Firestore)
- Home screen with balance, income, and expenses
- Reports screen with spending by category
- Selectable currency and dark mode
- Edit profile (change your name)
- Each user can only access their own data (Firestore security rules)

## Built with

- Flutter and Dart
- Firebase Authentication
- Cloud Firestore
- Reusable widgets, with `StreamBuilder` for live data

## Screenshots

| Login | Home | Reports | Dark mode |
|---|---|---|---|
| ![Login](screenshots/login.png) | ![Home](screenshots/home.png) | ![Reports](screenshots/reports.png) | ![Transaction](screenshots/transaction.png) | ![Profile](screenshots/profile.png) |

## How to run

This repo does not include the Firebase config files, so you connect the app to your own Firebase project:

1. Clone the repo and run `flutter pub get`.
2. Create a project at [console.firebase.google.com](https://console.firebase.google.com).
3. Turn on **Authentication** → Email/Password (and Google, if you want it).
4. Create a **Firestore** database and paste the rules from `firestore.rules` into the Rules tab.
5. Install the tools and connect the app:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This creates `lib/firebase_options.dart` and `android/app/google-services.json`.
6. For Google sign-in on Android, add your debug SHA-1 in the Firebase project settings.
7. Run `flutter run`.

## Future improvements

- Save settings (dark mode, currency) on the device
- Undo after deleting a transaction
- Date picker when adding a transaction
- Apple sign-in

## Author

Adoniyas Mita, Flutter developer, Addis Ababa.