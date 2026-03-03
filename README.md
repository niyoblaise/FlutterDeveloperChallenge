# Countries App

A modern, feature-rich Flutter application for exploring information about countries around the world. Built with clean architecture, robust state management, and a premium UI/UX.

## 🚀 Features

- **Country Browsing**: Explore a comprehensive list of countries with flags and key population data.
- **Detailed Information**: View in-depth statistics for each country, including Area, Region, Sub-region, and Timezones.
- **Search with Debouncing**: Fast, real-time search filtering with a debounce mechanism to prevent excessive processing.
- **Favorites System**: Save your favorite countries for easy access, with persistent storage across app restarts.
- **Dark Mode Support**: Seamlessly switch between light and dark themes.
- **UI/UX Polish**:
  - **Hero Animations**: Smooth flag transitions between screens.
  - **Shimmer Loaders**: Elegant skeleton screens during data fetching.
  - **Pull-to-Refresh**: Easily update the country list.
  - **Responsive Design**: Clean layout that adapts to different screen sizes.

## 🛠 Technology Stack & Choices

### 1. State Management: BLoC/Cubit
We chose **BLoC (Business Logic Component)** using **Cubit** for its predictability and scalability. It provides a clear separation between the UI and business logic, making the code easier to test and maintain. Cubit was specifically selected for its simplicity in managing straightforward states like loading, success, and error.

### 2. Networking: Dio
**Dio** was chosen as the HTTP client due to its rich feature set, including interceptors, global configuration, and robust error handling. It allows for efficient two-step data fetching (summaries for the list and full details for the specific screen).

### 3. Local Storage: Hive
**Hive** is used for persistent storage of favorite countries. It is an extremely fast, lightweight NoSQL database written in pure Dart, making it ideal for mobile apps that need fast read/write operations for user preferences.

### 4. Dependency Injection: GetIt
**GetIt** (Service Locator) is used to manage dependencies throughout the application. It ensures that services, repositories, and logic classes are easily accessible without tight coupling (Constructor Injection).

### 5. Data Modeling: Equatable
**Equatable** is used to ensure immutability and efficient state comparison, preventing unnecessary UI rebuilds when the data hasn't changed.

## 📦 How to Run

### Prerequisites
- Flutter SDK (latest stable version recommended)
- Android Studio / VS Code with Flutter extensions
- An Emulator or Physical Device

### Steps
1. **Clone the repository**:
   ```bash
   git clone https://github.com/niyoblaise/FlutterDeveloperChallenge
   cd a2sv_project
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Generate Hive Adapters**:
   Since the project uses Hive for local storage, you need to run the code generator:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application**:
   ```bash
   flutter run
   ```

## 🏗 Architecture Overview

The project follows a modular structure:
- **`core/`**: Dependency injection and global configurations.
- **`logic/`**: BLoC/Cubit classes for state management (Home, Detail, Favorites, Theme).
- **`models/`**: Immutable data models for API responses and local storage.
- **`repositories/`**: Data persistence logic (Hive integration).
- **`services/`**: Network communication (API methods).
- **`ui/`**: Screens, widgets, and theme definitions.

---
Built for the **Flutter Developer Challenge**.
