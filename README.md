<div align="center">

# 🍜 Foojo

### A modern Flutter food application built with Provider, SQLite, and secure local storage.

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Provider](https://img.shields.io/badge/Provider-State%20Management-blue?style=for-the-badge)](https://pub.dev/packages/provider)
[![SQLite](https://img.shields.io/badge/SQLite-sqflite-green?style=for-the-badge)](https://pub.dev/packages/sqflite)

*A Flutter application that combines food browsing, local persistence, and modern state management.*

</div>

---

# 📖 Table of Contents

- Overview
- Features
- Screenshots
- Tech Stack
- Project Structure
- Getting Started
- Storage Architecture
- Key Learnings
- Author

---

# 🔍 Overview

Foojo is a Flutter food application developed to practice building production-style mobile applications using multiple local storage solutions and Provider state management.

The project focuses on creating a realistic user experience while exploring different Flutter concepts including authentication, navigation, persistent storage, and theme management.

---

# 🚀 Features

| Feature | Description |
|----------|-------------|
| 🍕 Menu Browsing | Browse Pizza House & Burger Hub meals |
| 🔍 Search | Search meals by name |
| ➕ Community Meals | Add custom meals using SQLite |
| 🔐 Secure Authentication | Login credentials stored securely using flutter_secure_storage |
| 🌙 Theme Management | Light & Dark mode using Provider + SharedPreferences |
| 👤 User State | User information managed globally with Provider |
| 🚀 Smart App Flow | First launch and returning users follow different navigation flows |
| 💾 Local Storage | SQLite, SharedPreferences, and Secure Storage |
| 🖼 Cached Images | CachedNetworkImage with loading and error states |

---

# 🛠 Tech Stack

- Flutter
- Dart
- Provider
- GoRouter
- SQLite (sqflite)
- SharedPreferences
- flutter_secure_storage
- CachedNetworkImage
- flutter_screenutil

---

# 🗄 Storage Architecture

| Storage | Purpose |
|----------|----------|
| flutter_secure_storage | Login credentials |
| SharedPreferences | Theme & first launch state |
| SQLite | Community meals |

---

# 📂 Project Structure

```text
lib/
├── core/
│   ├── database/
│   ├── styles/
│   ├── providers/
│   ├── widgets/
│   └── extensions.dart
│
├── features/
│   ├── data/
│   │   ├── models/
│   │   ├── dbHelper/
│   │   └── app_services/
│   │
│   └── screens/
│       ├── splash/
│       ├── onboarding/
│       ├── login/
│       ├── register/
│       ├── home/
│       ├── meals/
│       ├── search/
│       └── payment/
│
├── routing/
│
└── main.dart
```

---

# 📸 Screenshots

| Login | Register | Home | Search |
|-------|----------|------|--------|
| <img src="assets/images/readme/login.jpg" width="180"/> | <img src="assets/images/readme/register.jpg" width="180"/> | <img src="assets/images/readme/homescreen.jpg" width="180"/> | <img src="assets/images/readme/searchFood.jpg" width="180"/> |

| Meals | Payment |
|--------|----------|
| <img src="assets/images/readme/mealsHome.jpg" width="180"/> | <img src="assets/images/readme/paymentMethod.jpg" width="180"/> |

---

# 🏁 Getting Started

```bash
git clone https://github.com/YoussefNasr2005/foojo_app.git

cd foojo_app

flutter pub get

flutter run
```

---

# 🧠 Key Learnings

This project provided hands-on experience with:

- Provider state management
- SQLite CRUD operations
- Repository-style local data handling
- SharedPreferences
- flutter_secure_storage
- GoRouter navigation
- App lifecycle and startup flow
- CachedNetworkImage
- CustomPainter
- Responsive UI using flutter_screenutil
- Code optimization using const constructors
- Safe BuildContext usage in asynchronous operations

---

# 📈 Version 2 Improvements

- ✅ Introduced Provider for Theme Management.
- ✅ Introduced Provider for User State Management.
- ✅ Redesigned application startup flow.
- ✅ First-time users now follow Registration → Splash → Onboarding.
- ✅ Returning users are taken directly to Home.
- ✅ Added const constructors where possible.
- ✅ Fixed BuildContext asynchronous warnings.
- ✅ General code cleanup and performance improvements.

---

# 👨‍💻 Author

**Youssef Nasr**

Flutter Developer passionate about building clean, scalable, and user-friendly mobile applications.

[![GitHub](https://img.shields.io/badge/GitHub-YoussefNasr2005-181717?style=flat&logo=github)](https://github.com/YoussefNasr2005)
