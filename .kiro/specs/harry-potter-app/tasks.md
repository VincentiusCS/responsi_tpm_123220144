# Implementation Plan: Harry Potter App

## Overview

Flutter mobile app (Responsi - Praktikum TPM) with GetX state management, SQLite persistence, and Potter API integration. Built incrementally: project setup → models → services → controllers → views → routing/wiring.

## Tasks

- [x] 1. Project setup and dependencies
  - [x] 1.1 Create Flutter project structure and configure pubspec.yaml
    - Add dependencies: get, sqflite, path_provider, http
    - Create folder structure: lib/routes, lib/controllers, lib/models, lib/services, lib/views
    - _Requirements: 8.1, 8.2, 8.3, 8.4, 8.5_

- [x] 2. Data models
  - [x] 2.1 Implement SpellModel
    - Create `lib/models/spell_model.dart`
    - Fields: spell (String), use (String)
    - Factory constructor `fromJson(Map<String, dynamic>)` and `toJson()` method
    - _Requirements: 7.1, 7.2, 7.3, 7.4_

  - [x] 2.2 Implement HouseModel
    - Create `lib/models/house_model.dart`
    - Fields: house (String), founder (String), emoji (String)
    - Factory constructor `fromJson(Map<String, dynamic>)` and `toJson()` method
    - _Requirements: 7.5, 7.6, 7.7, 7.8_

  - [x]* 2.3 Write unit tests for SpellModel and HouseModel
    - Test fromJson parsing with valid and edge-case data
    - Test toJson serialization
    - Test round-trip consistency (toJson → fromJson produces equivalent object)
    - _Requirements: 7.4, 7.8_

- [x] 3. Services layer
  - [x] 3.1 Implement DatabaseService
    - Create `lib/services/database_service.dart`
    - Initialize SQLite database with tables: session, favorite_spells, selected_house
    - Implement session methods: saveSession(username), getSession(), clearSession()
    - Implement favorites methods: addFavoriteSpell(spell), removeFavoriteSpell(spellName), getFavoriteSpells(), isSpellFavorited(spellName)
    - Implement house methods: saveSelectedHouse(houseName), getSelectedHouse()
    - _Requirements: 1.5, 1.6, 1.7, 4.1, 4.2, 4.4, 5.6, 8.4_

  - [x] 3.2 Implement ApiService
    - Create `lib/services/api_service.dart`
    - Implement fetchSpells() - GET https://potterapi-fedeperin.vercel.app/en/spells, return List<SpellModel>
    - Implement fetchHouses() - GET https://potterapi-fedeperin.vercel.app/en/houses, return List<HouseModel>
    - Handle HTTP errors and throw exceptions on non-200 responses
    - _Requirements: 3.1, 3.4, 5.1, 5.4, 8.5_

- [x] 4. Controllers
  - [x] 4.1 Implement AuthController
    - Create `lib/controllers/auth_controller.dart`
    - Reactive state: username (RxString), isLoggedIn (RxBool)
    - Implement checkSession() - read session from DatabaseService, update state
    - Implement validateUsername(value) - return error string if fewer than 5 characters
    - Implement validatePassword(value) - return error string if not equal to "123220144"
    - Implement login(username, password) - validate, save session, return success bool
    - Implement logout() - clear session via DatabaseService, navigate to login route
    - _Requirements: 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 2.6_

  - [x] 4.2 Implement SpellController
    - Create `lib/controllers/spell_controller.dart`
    - Reactive state: spells (RxList), favoriteSpells (RxList), isLoading (RxBool), errorMessage (RxString)
    - Implement fetchSpells() - call ApiService, handle loading/error states
    - Implement loadFavorites() - read from DatabaseService
    - Implement toggleFavorite(spell) - add/remove from DatabaseService and update favoriteSpells list
    - Implement isFavorite(spellName) - check if spell is in favorites
    - _Requirements: 3.1, 3.2, 3.3, 3.4, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6_

  - [x] 4.3 Implement HouseController
    - Create `lib/controllers/house_controller.dart`
    - Reactive state: houses (RxList), selectedHouse (RxString), isLoading (RxBool), errorMessage (RxString)
    - Implement fetchHouses() - call ApiService, handle loading/error states
    - Implement selectHouse(houseName) - save to DatabaseService, update selectedHouse
    - Implement loadSelectedHouse() - read from DatabaseService
    - _Requirements: 5.1, 5.2, 5.3, 5.4, 5.5, 5.6, 5.7_

  - [x] 4.4 Implement ProfileController
    - Create `lib/controllers/profile_controller.dart`
    - Reactive state: username (RxString), selectedHouse (RxString)
    - Implement loadProfile() - load username from session and selected house from DatabaseService
    - Implement getAvatarLetter() - return first character of username uppercased, or '?' if empty
    - _Requirements: 6.1, 6.2, 6.4_

- [x] 5. Checkpoint - Verify services and controllers
  - Ensure all tests pass, ask the user if questions arise.

- [x] 6. Views (UI)
  - [x] 6.1 Implement LoginPage
    - Create `lib/views/login_page.dart`
    - Form with TextFormField for username (validator: min 5 chars) and password (obscured)
    - Login ElevatedButton calling AuthController.login()
    - Display error messages via SnackBar or inline text on validation failure
    - _Requirements: 1.1, 1.2, 1.3, 1.4_

  - [x] 6.2 Implement HomePage
    - Create `lib/views/home_page.dart`
    - Display 3 navigation cards/tiles: Spells, Houses, Profile
    - AppBar with Logout IconButton calling AuthController.logout()
    - Each card navigates to respective route via Get.toNamed()
    - _Requirements: 2.1, 2.2, 2.3, 2.4, 2.5, 2.6_

  - [x] 6.3 Implement SpellView
    - Create `lib/views/spell_view.dart`
    - Obx widget observing SpellController state
    - CircularProgressIndicator when isLoading is true
    - Error text when errorMessage is not empty
    - ListView.builder showing spell name and use for each item
    - IconButton on each item: filled heart if favorited, outlined if not, calls toggleFavorite
    - FloatingActionButton or AppBar action to navigate to FavoriteSpellPage
    - _Requirements: 3.1, 3.2, 3.3, 3.5, 3.6, 3.7_

  - [x] 6.4 Implement FavoriteSpellPage
    - Create `lib/views/favorite_spell_page.dart`
    - Load favorites via SpellController.loadFavorites() on init
    - ListView.builder showing favorited spells with name and use
    - Remove IconButton on each item calling toggleFavorite to unfavorite
    - List updates reactively when item is removed
    - _Requirements: 4.4, 4.5, 4.6_

  - [x] 6.5 Implement HouseView
    - Create `lib/views/house_view.dart`
    - Obx widget observing HouseController state
    - CircularProgressIndicator when isLoading is true
    - Error text when errorMessage is not empty
    - ListView.builder/GridView showing house name, founder, and emoji
    - Visual highlight (border, color, or check icon) on the selected house
    - GestureDetector/InkWell on each item calling selectHouse()
    - _Requirements: 5.1, 5.2, 5.3, 5.5, 5.6, 5.7_

  - [x] 6.6 Implement ProfilePage
    - Create `lib/views/profile_page.dart`
    - CircleAvatar displaying getAvatarLetter() with colored background
    - Text widget showing username
    - Text widget showing selected house (or "No house selected")
    - Card/section with "Kesan & Pesan Praktikum TPM" containing student feedback text
    - Logout ElevatedButton calling AuthController.logout()
    - _Requirements: 6.1, 6.2, 6.3, 6.4, 6.5, 6.6_

- [x] 7. Routing and app wiring
  - [x] 7.1 Implement AppRoutes and configure main.dart
    - Create `lib/routes/app_routes.dart` with route constants and GetPage list
    - Routes: /login, /home, /spells, /favorites, /houses, /profile
    - Update `lib/main.dart` with GetMaterialApp, initialRoute, getPages
    - Register DatabaseService and ApiService with Get.put() before runApp
    - Register controllers with Get.lazyPut() in route bindings or at startup
    - Determine initialRoute by checking session state from DatabaseService
    - _Requirements: 8.1, 8.2, 8.3, 8.4_

- [x] 8. Final checkpoint
  - Ensure all tests pass, ask the user if questions arise.

## Notes

- Tasks marked with `*` are optional and can be skipped for faster MVP
- Each task references specific requirements for traceability
- This is a school project - keep implementations simple and functional
- All navigation uses GetX named routes (Get.toNamed, Get.offAllNamed)
- The design uses Dart/Flutter throughout, no language selection needed
