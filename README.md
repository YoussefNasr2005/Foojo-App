# 🍜 Foojo — Food App

> A Flutter food app that combines menu browsing with community meal suggestions, built as a hands-on practice project for local storage in Flutter.

---

## About

Foojo started as a UI/UX Figma design for a food browsing app, then evolved into a full Flutter project with a community twist — users can browse a curated menu of pizzas and burgers, and also suggest their own meals. The app was built intentionally as a **local-storage playground** to practice three different Flutter storage solutions in one real project.

---

## Features

- 🍕 **Menu browsing** — Browse Pizza House & Burger Hub categories with a dedicated search screen
- ➕ **Meal suggestions** — Add up to 4 custom meals with image URL, name, and rating
- 🔐 **Secure login** — Email & password stored with `flutter_secure_storage`
- 🌗 **Dark / Light theme** — Theme preference persisted via `SharedPreferences`
- 📡 **Network images** — `CachedNetworkImage` with loading indicator and fallback error widget
- 🗃️ **Local database** — SQLite via `sqflite` for full CRUD on meal suggestions

---

## Storage Architecture

| Storage | Purpose |
|---|---|
| `flutter_secure_storage` | Email & password credentials |
| `SharedPreferences` | Dark / light theme toggle |
| `sqflite` (SQLite) | MealModel persistence (max 4 meals) |

---

## Screens & Routes

| Screen | Route |
|---|---|
| Splash | `/splash` |
| Login | `/login` |
| Home | `/home` |
| Search (Pizza / Burger) | `/search` |
| Meals Home | `/meals` |
| Add Meal | `/add-meal` |
| Food Detail | `/detail` |

Navigation is handled by **GoRouter** with a centralized `RouterGenerator` and `AppRoutes` constants class.

---

## Project Structure

```
lib/
├── core/
│   ├── styles/          # app_colors, app_text_style, app_themes
│   ├── widgets/         # food_item, customize_main_categories
│   └── extensions.dart
├── features/
│   ├── data/
│   │   ├── models/      # meal_model.dart
│   │   ├── dbHelper/    # dbhelper.dart (sqflite singleton)
│   │   └── app_services/ # shared_prefs, secure_storage
│   └── screens/         # home, meals, search, detail, add_meal, login, splash
├── routing/
│   ├── router_generator.dart
│   └── app_routes.dart
└── main.dart
```

---

## Dependencies

```yaml
dependencies:
  go_router: ^17.2.0
  sqflite: ^2.4.2
  path: ^1.9.1
  shared_preferences: ^2.5.5
  flutter_secure_storage: ^10.0.0
  cached_network_image: ^3.4.1
  flutter_screenutil: ^5.9.3
  google_fonts: ^8.0.2
  flutter_svg: ^2.2.4
  carousel_slider: ^5.1.2
  dots_indicator: ^4.0.1
  pin_code_fields: ^9.3.0
  cupertino_icons: ^1.0.8
```

---

## Screenshots

| Login | Register | Home | Search |
|---|---|---|---|
| <img src="assets/images/readme/login.jpg" width="180"/> | <img src="assets/images/readme/register.jpg" width="180"/> | <img src="assets/images/readme/homescreen.jpg" width="180"/> | <img src="assets/images/readme/searchFood.jpg" width="180"/> |

| Meals Home | Payment Method |
|---|---|
| <img src="assets/images/readme/mealsHome.jpg" width="180"/> | <img src="assets/images/readme/paymentMethod.jpg" width="180"/> |

---

## Getting Started

```bash
# Clone the repo
git clone https://github.com/YoussefNasr2005/foojo_app.git
cd foojo_app

# Install dependencies
flutter pub get

# Run the app
flutter run
```

> Requires Flutter SDK `^3.11.1`

---

## What I Practiced

- **GoRouter** navigation with named routes and typed `extra` parameters
- **SQLite** schema design, singleton pattern, and `fromMap` / `toMap` serialization
- **Three storage layers** in one app — each for a different use case
- **CustomPainter** for splash screen and login screen decorative elements
- **Theme system** with explicit `ColorScheme` for both light and dark modes
- **CachedNetworkImage** with graceful error and loading states

---

## Author

**Youssef Nasr** · BIS Student · Flutter Developer · NTI UI/UX Certified

[![GitHub](https://img.shields.io/badge/GitHub-YoussefNasr2005-181717?style=flat&logo=github)](https://github.com/YoussefNasr2005)

