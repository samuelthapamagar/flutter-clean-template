# Flutter Clean Architecture Template

A production-ready Flutter starter template built on **Clean Architecture** with a feature-first folder structure. It comes pre-wired with state management, dependency injection, routing, networking, localization, flavors, and environment configuration — so you can skip the boilerplate and start building features on day one.

## ✨ What's Included

- **Clean Architecture** — strict separation of `data`, `domain`, and `presentation` layers per feature
- **Feature-first structure** — each feature is self-contained and easy to add, remove, or test
- **State management** — [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit) with a reusable `CommonState` and BLoC wrapper widgets
- **Dependency injection** — [get_it](https://pub.dev/packages/get_it) + [injectable](https://pub.dev/packages/injectable) (annotation-driven, code-generated)
- **Routing** — [auto_route](https://pub.dev/packages/auto_route) with type-safe, code-generated routes
- **Networking** — [dio](https://pub.dev/packages/dio) with a centralized `ApiHelper` and typed `AppException` handling
- **Local storage** — [hive](https://pub.dev/packages/hive) for app data, [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage) for tokens/credentials
- **Immutable models** — [freezed](https://pub.dev/packages/freezed) + [json_serializable](https://pub.dev/packages/json_serializable)
- **Localization** — [easy_localization](https://pub.dev/packages/easy_localization) with JSON translation files (`en`, `ne` included)
- **Flavors & environments** — `development`, `staging`, `production` flavors with separate `.env` files via [flutter_dotenv](https://pub.dev/packages/flutter_dotenv)
- **Theming** — centralized `AppThemes` / `AppColors` with [google_fonts](https://pub.dev/packages/google_fonts) and [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) for responsive sizing
- **Biometric auth** — [local_auth](https://pub.dev/packages/local_auth) with a ready-made `BiometricService`
- **Reusable UI kit** — buttons, text fields, OTP input, loaders, shimmers, empty/error placeholders, snackbars, and more under `core/widgets`
- **Example features** — `splash`, `auth` (login/logout with token handling), `dashboard` (bottom navigation), and `home` as reference implementations

## 🏗 Architecture

Each feature follows the classic three-layer Clean Architecture flow:

```
Presentation (UI, Cubit/Bloc)
        │  calls
        ▼
Domain (Entities, UseCases, Repository contracts)
        │  implemented by
        ▼
Data (Models, DataSources, Repository implementations)
```

- **Domain** is pure Dart — no Flutter, no packages that touch IO. It defines `entities`, `usecases` (via the `UseCase` / `AsyncUseCase` interfaces in `core/interface`), and abstract `repositories`.
- **Data** implements the domain repository contracts using remote data sources (Dio) and local services (Hive / secure storage). Models map to entities via `toEntity()`.
- **Presentation** holds screens, widgets, and Cubits. Cubits depend only on use cases / repositories from the domain layer.

Dependencies always point inward: `presentation → domain ← data`.

## 📂 Project Structure

```
lib/
├── main_development.dart      # Entry point (dev flavor)
├── main_production.dart       # Entry point (prod flavor)
├── entry_point.dart           # Shared app bootstrap (env, DI, localization, DB)
├── injectable/                # get_it + injectable setup and generated config
├── core/                      # Shared, feature-agnostic code
│   ├── api_helpers/           # Dio setup, API constants, exception handling
│   ├── bloc/                  # Global bloc providers, CommonState
│   ├── constants/             # App constants, env config, assets, locale keys
│   ├── database/              # Hive database service
│   ├── interface/             # UseCase / AsyncUseCase base contracts
│   ├── router/                # auto_route configuration
│   ├── services/              # Cross-cutting services (biometrics, user session)
│   ├── theme/                 # Colors and theme data
│   ├── utils/                 # Logger, validators, formatters, enums
│   ├── widgets/               # Reusable UI components
│   └── wrapper/               # Localization / BLoC wrapper widgets
└── features/
    └── <feature_name>/
        ├── data/
        │   ├── datasources/   # Remote/local data sources
        │   ├── models/        # DTOs (freezed + json_serializable)
        │   └── repositories/  # Repository implementations
        ├── domain/
        │   ├── entities/      # Business objects
        │   ├── repositories/  # Abstract repository contracts
        │   └── usecases/      # Application-specific business rules
        └── presentation/
            ├── cubit/         # State management
            ├── screens/       # Route-level pages
            └── widgets/       # Feature-scoped widgets
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (Dart `^3.11.3`)
- An editor with Flutter tooling (VS Code / Android Studio)

### Setup

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd <project-directory>
   flutter pub get
   ```

2. **Configure environment files**

   Create/update `.env.dev` and `.env.prod` in the project root (they are loaded per flavor):

   ```env
   BASE_URL=https://api.example.com
   ```

3. **Run code generation** (injectable, auto_route, freezed, json_serializable)

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**

   ```bash
   # Development
   flutter run --flavor development -t lib/main_development.dart

   # Production
   flutter run --flavor production -t lib/main_production.dart
   ```

### Build

```bash
# Android
flutter build apk --flavor production -t lib/main_production.dart

# iOS
flutter build ipa --flavor production -t lib/main_production.dart
```

## ➕ Adding a New Feature

1. Create the folder skeleton: `lib/features/<feature>/{data,domain,presentation}`.
2. **Domain first**: define the entity, the abstract repository, and a use case extending `AsyncUseCase<ReturnType, Param>` (use `NoParam` when there's no input).
3. **Data**: create the freezed model with `toEntity()`, the data source, and the repository implementation annotated with `@LazySingleton(as: YourRepository)`.
4. **Presentation**: create the Cubit (inject the use case), the screen annotated with `@RoutePage()`, and register the route in `core/router/app_router.dart`.
5. Regenerate: `dart run build_runner build --delete-conflicting-outputs`.

## 🌍 Localization

Translations live in `assets/translations/` as JSON (e.g. `en.json`, `ne.json`). Add keys to the JSON files, mirror them in `core/constants/locale_keys.dart`, and use them with `LocaleKeys.yourKey.tr()`.

## 🎨 Using This Template for Your App

### 1. Rename the Dart package

1. Change `name:` in `pubspec.yaml` (e.g. `my_app`).
2. Rewrite every import — search and replace `package:flutter_clean_template/` → `package:my_app/` across the repo (including generated `*.g.dart` / `*.config.dart` files, or regenerate them in the next step).
3. Re-resolve and regenerate:

   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

### 2. Change the app display name

The visible app name is defined once per flavor on each platform:

| Where | File | What to edit |
| --- | --- | --- |
| Android | `android/app/build.gradle.kts` | `manifestPlaceholders["appName"]` inside each `productFlavors` block — `AndroidManifest.xml` reads it via `android:label="${appName}"` |
| iOS | `ios/Runner.xcodeproj/project.pbxproj` | The user-defined `FLAVOR_APP_NAME` build setting per configuration — `Info.plist` reads it for `CFBundleDisplayName` / `CFBundleName`. In Xcode: Runner target → Build Settings → User-Defined → `FLAVOR_APP_NAME`. Values with spaces must be quoted (`FLAVOR_APP_NAME = "My App";`) |
| In-app | `lib/core/constants/locale_keys.dart` | `LocaleKeys.appName` (used by UI text) |
| macOS | `macos/Runner/Configs/AppInfo.xcconfig` | `PRODUCT_NAME` |
| Web | `web/manifest.json`, `web/index.html` | `name` / `short_name` and the `<title>` tag |
| Linux | `linux/CMakeLists.txt`, `linux/runner/my_application.cc` | `BINARY_NAME` and the window/header-bar title |

### 3. Change the application / bundle ID

The template ships with `com.example.flutter.clean` everywhere. Either use the [change_app_package_name](https://pub.dev/packages/change_app_package_name) package, or by hand:

- **Android**: `applicationId` in `android/app/build.gradle.kts` (flavors append `.dev` / `.stg` automatically), and move `MainActivity.kt` to a directory matching the new package.
- **iOS**: `PRODUCT_BUNDLE_IDENTIFIER` per configuration (Xcode → Runner target → Signing & Capabilities, or edit `project.pbxproj`).
- **macOS**: `PRODUCT_BUNDLE_IDENTIFIER` in `macos/Runner/Configs/AppInfo.xcconfig`.
- **Linux**: `APPLICATION_ID` in `linux/CMakeLists.txt`.

### 4. Finish up

- Update `description` in `pubspec.yaml`.
- Replace the launcher icon at `assets/icons/app_logo.png` and run `dart run flutter_launcher_icons`.
- Point `BASE_URL` in `.env.dev` / `.env.prod` at your API.
- Delete or repurpose the example features (`home`, `auth`) to fit your product.

## 📄 License

This project is available under the [MIT License](LICENSE).
