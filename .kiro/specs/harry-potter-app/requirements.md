# Requirements Document

## Introduction

Harry Potter App is a Flutter mobile application built as a school exam project (Responsi - Praktikum Teknologi dan Pemrograman Mobile). The app allows users to browse Harry Potter spells and houses from a public API, manage favorite spells, select a house, and view their profile. The app uses GetX for state management and routing, SQLite (sqflite + path_provider packages) for local persistence, and the HTTP package for API requests.

**Student:** Vincentius Christian Sugianto (NIM: 123220144)
**Repository:** responsi-123220144

## Glossary

- **App**: The Harry Potter Flutter mobile application
- **Login_Page**: The authentication screen where users enter credentials
- **Home_Page**: The main menu screen with navigation to Spells, Houses, and Profile
- **Spell_View**: The screen displaying all spells fetched from the API
- **Favorite_Spell_Page**: The screen displaying user's favorited spells
- **House_View**: The screen displaying all Hogwarts houses from the API
- **Profile_Page**: The screen displaying user information and preferences
- **Auth_Controller**: The controller managing authentication state and session persistence
- **Spell_Controller**: The controller managing spell data, loading states, and favorites
- **House_Controller**: The controller managing house data and house selection
- **Profile_Controller**: The controller managing profile display data
- **API_Service**: The service responsible for making HTTP requests to the Potter API
- **Local_Storage**: SQLite database (sqflite package) persistence layer for session, favorites, and house selection
- **Spell_Model**: Data model with fields: spell (String), use (String)
- **House_Model**: Data model with fields: house (String), founder (String), emoji (String)
- **NIM**: Student identification number (123220144), used as the login password

## Requirements

### Requirement 1: User Authentication

**User Story:** As a student, I want to log in with my username and NIM as password, so that I can access the app securely.

#### Acceptance Criteria

1. WHEN the user submits login credentials, THE Login_Page SHALL validate that the username contains a minimum of 5 characters
2. IF the username contains fewer than 5 characters, THEN THE Login_Page SHALL display an error message indicating the minimum length requirement
3. WHEN the user submits login credentials, THE Auth_Controller SHALL verify that the password matches the value "123220144"
4. IF the password does not match "123220144", THEN THE Login_Page SHALL display an error message indicating invalid credentials
5. WHEN login is successful, THE Auth_Controller SHALL store "isLoggedIn" as true and "username" as the entered username in Local_Storage
6. WHEN the App starts and Local_Storage contains "isLoggedIn" as true, THE App SHALL navigate directly to Home_Page without showing Login_Page
7. WHEN the App starts and Local_Storage does not contain "isLoggedIn" as true, THE App SHALL navigate to Login_Page

### Requirement 2: Home Page Navigation

**User Story:** As a user, I want to see a menu with Spells, Houses, and Profile options, so that I can navigate to different sections of the app.

#### Acceptance Criteria

1. THE Home_Page SHALL display three navigation menu items: Spells, Houses, and Profile
2. WHEN the user taps the Spells menu item, THE App SHALL navigate to Spell_View
3. WHEN the user taps the Houses menu item, THE App SHALL navigate to House_View
4. WHEN the user taps the Profile menu item, THE App SHALL navigate to Profile_Page
5. THE Home_Page SHALL display a Logout button in the AppBar
6. WHEN the user taps the Logout button, THE Auth_Controller SHALL clear "isLoggedIn" and "username" from Local_Storage and navigate to Login_Page

### Requirement 3: Spell List Display

**User Story:** As a user, I want to browse all Harry Potter spells, so that I can learn about different spells in the wizarding world.

#### Acceptance Criteria

1. WHEN Spell_View is opened, THE Spell_Controller SHALL fetch spell data from "https://potterapi-fedeperin.vercel.app/en/spells"
2. WHILE the API request is in progress, THE Spell_View SHALL display a loading indicator
3. IF the API request fails, THEN THE Spell_View SHALL display an error message to the user
4. WHEN spell data is received, THE Spell_Controller SHALL parse the JSON response into a list of Spell_Model objects
5. THE Spell_View SHALL display each spell item showing the spell name and its use/function
6. THE Spell_View SHALL display a favorite toggle button on each spell item
7. THE Spell_View SHALL display a navigation button to Favorite_Spell_Page

### Requirement 4: Spell Favorites Management

**User Story:** As a user, I want to save my favorite spells, so that I can quickly access them later.

#### Acceptance Criteria

1. WHEN the user taps the favorite toggle button on a spell that is not favorited, THE Spell_Controller SHALL add that spell to the favorites list in Local_Storage under the key "favorite_spells"
2. WHEN the user taps the favorite toggle button on a spell that is already favorited, THE Spell_Controller SHALL remove that spell from the favorites list in Local_Storage
3. THE Spell_View SHALL visually indicate which spells are currently in the favorites list
4. WHEN Favorite_Spell_Page is opened, THE Spell_Controller SHALL load favorite spells from Local_Storage using the key "favorite_spells"
5. THE Favorite_Spell_Page SHALL display all favorited spells showing spell name and use/function
6. WHEN the user removes a spell from favorites on Favorite_Spell_Page, THE Spell_Controller SHALL update Local_Storage and remove the spell from the displayed list

### Requirement 5: House List Display and Selection

**User Story:** As a user, I want to browse Hogwarts houses and select one as my house, so that I can identify with a house.

#### Acceptance Criteria

1. WHEN House_View is opened, THE House_Controller SHALL fetch house data from "https://potterapi-fedeperin.vercel.app/en/houses"
2. WHILE the API request is in progress, THE House_View SHALL display a loading indicator
3. IF the API request fails, THEN THE House_View SHALL display an error message to the user
4. WHEN house data is received, THE House_Controller SHALL parse the JSON response into a list of House_Model objects
5. THE House_View SHALL display each house item showing the house name, founder, and emoji
6. WHEN the user selects a house, THE House_Controller SHALL save the selected house to Local_Storage
7. THE House_View SHALL visually indicate which house is currently selected

### Requirement 6: Profile Display

**User Story:** As a user, I want to view my profile information, so that I can see my username, selected house, and provide feedback.

#### Acceptance Criteria

1. THE Profile_Page SHALL display an avatar showing the first character of the username in uppercase
2. THE Profile_Page SHALL display the current username
3. THE Profile_Page SHALL display a "Kesan & Pesan Praktikum TPM" section with the student's feedback text
4. THE Profile_Page SHALL display the user's selected house from Local_Storage
5. THE Profile_Page SHALL display a Logout button
6. WHEN the user taps the Logout button on Profile_Page, THE Auth_Controller SHALL clear session data from Local_Storage and navigate to Login_Page

### Requirement 7: Data Models

**User Story:** As a developer, I want well-defined data models, so that API responses are properly structured and type-safe.

#### Acceptance Criteria

1. THE Spell_Model SHALL contain two fields: "spell" of type String and "use" of type String
2. THE Spell_Model SHALL provide a factory constructor to parse from a JSON map
3. THE Spell_Model SHALL provide a method to convert to a JSON map for Local_Storage serialization
4. FOR ALL valid Spell_Model objects, converting to JSON then parsing from JSON SHALL produce an equivalent Spell_Model object (round-trip property)
5. THE House_Model SHALL contain three fields: "house" of type String, "founder" of type String, and "emoji" of type String
6. THE House_Model SHALL provide a factory constructor to parse from a JSON map
7. THE House_Model SHALL provide a method to convert to a JSON map for Local_Storage serialization
8. FOR ALL valid House_Model objects, converting to JSON then parsing from JSON SHALL produce an equivalent House_Model object (round-trip property)

### Requirement 8: App Architecture and Routing

**User Story:** As a developer, I want a clean architecture with GetX routing and dependency injection, so that the code is maintainable and well-organized.

#### Acceptance Criteria

1. THE App SHALL use GetX named routes for all navigation between pages
2. THE App SHALL define all routes in a centralized app_routes.dart file
3. THE App SHALL use GetX dependency injection to register controllers
4. THE App SHALL initialize the SQLite database before running the application
5. THE App SHALL use a single API_Service class for all HTTP requests to the Potter API
