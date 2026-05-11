# Flutter Firebase Task Manager App

A complete Flutter Task Manager application using Firebase Authentication, Cloud Firestore, and REST API integration.

---

# Features

- User Signup
- User Login
- User Logout
- Add Tasks
- Edit Tasks
- Delete Tasks
- Mark Tasks Complete
- Firebase Authentication
- Cloud Firestore Database
- REST API Quote Integration
- Clean Folder Structure
- Responsive UI

---

# Technologies Used

- Flutter
- Dart
- Firebase Authentication
- Cloud Firestore
- REST API
- Android Studio

---

# Project Structure

```bash
lib/
│
├── models/
│   └── task_model.dart
│
├── services/
│   ├── auth_service.dart
│   ├── firestore_service.dart
│   └── api_service.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── add_task_screen.dart
│   └── edit_task_screen.dart
│
├── widgets/
│   ├── custom_button.dart
│   ├── custom_textfield.dart
│   └── task_tile.dart
│
└── main.dart
```

---

# Application Flow

1. User creates account using Signup Screen.
2. User logs into the application.
3. User can add tasks.
4. Tasks are stored in Firebase Firestore.
5. User can:
    - Edit tasks
    - Delete tasks
    - Mark tasks completed
6. REST API fetches motivational quotes.
7. User can logout securely.

---

# Firebase Setup

## Step 1

Create Firebase project from:

https://console.firebase.google.com/

---

## Step 2

Enable:

- Authentication
- Firestore Database

---

## Step 3

Run command:

```bash
flutterfire configure
```

---

## Step 4

Add:

```bash
google-services.json
```

inside:

```bash
android/app/
```

---

# Packages Used

```yaml
firebase_core:
firebase_auth:
cloud_firestore:
http:
```

---

# Installation

## Clone Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_LINK
```

---

## Open Project

```bash
cd task_manager
```

---

## Install Packages

```bash
flutter pub get
```

---

## Run Project

```bash
flutter run
```

---

# Screens

- Login Screen
- Signup Screen
- Home Screen
- Add Task Screen
- Edit Task Screen

---

# Design

- Material UI Design
- Responsive Layout
- Reusable Widgets
- Clean Code Architecture

---

# Author

Prashant Pandey

---

# Output

The application successfully performs:

- Authentication
- CRUD Operations
- API Integration
- Firebase Integration

---