# Design Document: Harry Potter App

## Overview

A Flutter mobile application for browsing Harry Potter spells and houses, built as a school exam project (Responsi - Praktikum TPM). The app features authentication with session persistence, API-driven content (spells & houses), local favorites management, house selection, and a profile page.

**Tech Stack:**
- Framework: Flutter
- State Management & Routing: GetX
- Local Storage: SQLite (sqflite + path_provider)
- HTTP Client: http package
- APIs: Potter API (https://potterapi-fedeperin.vercel.app/en/)

## Architecture

The app follows a simple MVC-like pattern using GetX:

```
┌─────────────────────────────────────────────────┐
│                    Views (UI)                     │
│  Login | Home | Spells | Favorites | Houses | Profile │
└──────────────────────┬──────────────────────────┘
                       │ observes / calls
┌──────────────────────▼──────────────────────────┐
│               Controllers (GetX)                 │
│  AuthController | SpellController | HouseController | ProfileController │
└──────────┬───────────────────────────┬──────────┘
           │                           │
┌──────────▼──────────┐   ┌───────────▼───────────┐
│   DatabaseService    │   │     ApiService         │
│   (SQLite/sqflite)   │   │     (http package)     │
└─────────────────────┘   └───────────────────────┘
```

**Routing:** GetX named routes defined in `app_routes.dart`. Initial route determined by session state in SQLite.

**Dependency Injection:** Controllers and services registered via `Get.put()` / `Get.lazyPut()` at app startup.

## Components and Interfaces

### Folder Structure

```
lib/
├── main.dart
├── routes/
│   └── app_routes.dart
├── controllers/
│   ├── auth_controller.dart
│   ├── spell_controller.dart
│   ├── house_controller.dart
│   └── profile_controller.dart
├── models/
│   ├── spell_model.dart
│   └── house_model.dart
├── services/
│   ├── api_service.dart
│   └── database_service.dart
├── views/
│   ├── login_page.dart
│   ├── home_page.dart
│   ├── spell_view.dart
│   ├── favorite_spell_page.dart
│   ├── house_view.dart
│   └── profile_page.dart
└── widgets/
```

### Services

#### DatabaseService

Singleton service managing SQLite operations.

```dart
class DatabaseService {
  static Database? _database;

  Future<Database> get database async { ... }
  Future<void> initDatabase() async { ... }

  // Session
  Future<void> saveSession(String username) async { ... }
  Future<Map<String, dynamic>?> getSession() async { ... }
  Future<void> clearSession() async { ... }

  // Favorites
  Future<void> addFavoriteSpell(SpellModel spell) async { ... }
  Future<void> removeFavoriteSpell(String spellName) async { ... }
  Future<List<SpellModel>> getFavoriteSpells() async { ... }
  Future<bool> isSpellFavorited(String spellName) async { ... }

  // House selection
  Future<void> saveSelectedHouse(String houseName) async { ... }
  Future<String?> getSelectedHouse() async { ... }
}
```

**SQLite Tables:**
- `session`: columns `id INTEGER PRIMARY KEY`, `username TEXT`, `isLoggedIn INTEGER`
- `favorite_spells`: columns `id INTEGER PRIMARY KEY AUTOINCREMENT`, `spell TEXT`, `use TEXT`
- `selected_house`: columns `id INTEGER PRIMARY KEY`, `house TEXT`

#### ApiService

Handles all HTTP GET requests to the Potter API.

```dart
class ApiService {
  static const String baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  Future<List<SpellModel>> fetchSpells() async { ... }
  Future<List<HouseModel>> fetchHouses() async { ... }
}
```

### Controllers

#### AuthController

```dart
class AuthController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();
  var username = ''.obs;
  var isLoggedIn = false.obs;

  Future<void> checkSession() async { ... }
  String? validateUsername(String value) { ... } // min 5 chars
  String? validatePassword(String value) { ... } // must equal "123220144"
  Future<bool> login(String username, String password) async { ... }
  Future<void> logout() async { ... }
}
```

#### SpellController

```dart
class SpellController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final DatabaseService _db = Get.find<DatabaseService>();

  var spells = <SpellModel>[].obs;
  var favoriteSpells = <SpellModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchSpells() async { ... }
  Future<void> loadFavorites() async { ... }
  Future<void> toggleFavorite(SpellModel spell) async { ... }
  bool isFavorite(String spellName) { ... }
}
```

#### HouseController

```dart
class HouseController extends GetxController {
  final ApiService _api = Get.find<ApiService>();
  final DatabaseService _db = Get.find<DatabaseService>();

  var houses = <HouseModel>[].obs;
  var selectedHouse = ''.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchHouses() async { ... }
  Future<void> selectHouse(String houseName) async { ... }
  Future<void> loadSelectedHouse() async { ... }
}
```

#### ProfileController

```dart
class ProfileController extends GetxController {
  final DatabaseService _db = Get.find<DatabaseService>();

  var username = ''.obs;
  var selectedHouse = ''.obs;

  Future<void> loadProfile() async { ... }
  String getAvatarLetter() => username.value.isNotEmpty
      ? username.value[0].toUpperCase() : '?';
}
```

### Models

#### SpellModel

```dart
class SpellModel {
  final String spell;
  final String use;

  SpellModel({required this.spell, required this.use});

  factory SpellModel.fromJson(Map<String, dynamic> json) =>
      SpellModel(spell: json['spell'] ?? '', use: json['use'] ?? '');

  Map<String, dynamic> toJson() => {'spell': spell, 'use': use};
}
```

#### HouseModel

```dart
class HouseModel {
  final String house;
  final String founder;
  final String emoji;

  HouseModel({required this.house, required this.founder, required this.emoji});

  factory HouseModel.fromJson(Map<String, dynamic> json) =>
      HouseModel(
        house: json['house'] ?? '',
        founder: json['founder'] ?? '',
        emoji: json['emoji'] ?? '',
      );

  Map<String, dynamic> toJson() =>
      {'house': house, 'founder': founder, 'emoji': emoji};
}
```

### Views

| View | Key Widgets | Controller |
|------|-------------|------------|
| LoginPage | TextFormField (username, password), ElevatedButton | AuthController |
| HomePage | GridView/ListView with 3 menu cards, AppBar with logout | AuthController |
| SpellView | ListView.builder, CircularProgressIndicator, IconButton (favorite), FloatingActionButton (nav to favorites) | SpellController |
| FavoriteSpellPage | ListView.builder, IconButton (remove) | SpellController |
| HouseView | ListView.builder/GridView, CircularProgressIndicator, selection highlight | HouseController |
| ProfilePage | CircleAvatar, Text widgets, ElevatedButton (logout) | AuthController, ProfileController |

### Routes

```dart
class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const spells = '/spells';
  static const favorites = '/favorites';
  static const houses = '/houses';
  static const profile = '/profile';

  static final routes = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: spells, page: () => SpellView()),
    GetPage(name: favorites, page: () => FavoriteSpellPage()),
    GetPage(name: houses, page: () => HouseView()),
    GetPage(name: profile, page: () => ProfilePage()),
  ];
}
```

## Data Models

### SpellModel

| Field | Type | Source JSON Key | Description |
|-------|------|-----------------|-------------|
| spell | String | `spell` | Name of the spell |
| use | String | `use` | Description of what the spell does |

### HouseModel

| Field | Type | Source JSON Key | Description |
|-------|------|-----------------|-------------|
| house | String | `house` | Name of the Hogwarts house |
| founder | String | `founder` | Founder of the house |
| emoji | String | `emoji` | Emoji representing the house |

### SQLite Schema

**session table:**
```sql
CREATE TABLE session (
  id INTEGER PRIMARY KEY,
  username TEXT NOT NULL,
  isLoggedIn INTEGER NOT NULL DEFAULT 0
)
```

**favorite_spells table:**
```sql
CREATE TABLE favorite_spells (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  spell TEXT NOT NULL,
  use TEXT NOT NULL
)
```

**selected_house table:**
```sql
CREATE TABLE selected_house (
  id INTEGER PRIMARY KEY,
  house TEXT NOT NULL
)
```

### API Response Formats

**Spells API** (`GET /en/spells`):
```json
[
  { "spell": "Expelliarmus", "use": "Disarms your opponent" },
  { "spell": "Lumos", "use": "Creates light at wand tip" }
]
```

**Houses API** (`GET /en/houses`):
```json
[
  { "house": "Gryffindor", "emoji": "🦁", "founder": "Godric Gryffindor", ... },
  { "house": "Slytherin", "emoji": "🐍", "founder": "Salazar Slytherin", ... }
]
```

