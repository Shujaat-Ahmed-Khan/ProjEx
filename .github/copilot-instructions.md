# Copilot Instructions for ProjEx Flutter App

## Overview
ProjEx is a Flutter-based project management app with role-based interfaces for team leads and members. The app focuses on UI/UX matching HTML designs, using Material 3 principles with custom theming.

## Architecture
- **Entry Point**: `lib/main.dart` defines MaterialApp with route-based navigation.
- **Navigation**: Centralized routes in `lib/navigation/routes.dart` (e.g., `/login`, `/lead/dashboard`).
- **Screens**: Organized by role in `lib/screens/` (team_lead/, team_member/), each screen is a StatefulWidget with form validation.
- **Shared Components**: Layouts in `lib/widgets/` (e.g., `TeamLeadLayout` for consistent sidebar/topbar).
- **Theming**: Centralized in `lib/theme/app_theme.dart` using Google Fonts (Inter) and custom colors/spacing.
- **Data Flow**: Simple navigation-based flow; no complex state management (uses setState). Screens converted from HTML prototypes (see comments in `login_screen.dart`).

## Key Patterns
- **Role-Based Structure**: Separate subfolders for team_lead and team_member screens, mirroring navigation routes.
- **Responsive Layout**: Use `MediaQuery.of(context).size` for desktop/mobile breakpoints (width > 900).
- **Form Handling**: GlobalKey<FormState> for validation, TextEditingController for inputs (dispose in `dispose()`).
- **Navigation**: `Navigator.pushReplacementNamed(context, Routes.routeName)` for route transitions.
- **Styling**: Access AppTheme constants (e.g., `AppTheme.primaryBlue`, `AppTheme.spacingM`) instead of hardcoded values.

## Workflows
- **Build**: `flutter pub get` to install deps, `flutter build apk`/`flutter build ios` for platform builds.
- **Run**: `flutter run` (auto-detects device) or `flutter run -d chrome` for web.
- **Test**: `flutter test` for unit tests; no integration tests configured.
- **Debug**: Standard Flutter debugger; hot reload via IDE or `flutter run --hot`.
- **Lint**: `flutter analyze` (uses flutter_lints; see `analysis_options.yaml`).

## Conventions
- **Imports**: Relative imports within lib/ (e.g., `../theme/app_theme.dart`).
- **Comments**: Include feature lists in class docstrings (e.g., `/// Features: - Email input...`).
- **File Naming**: snake_case for files (e.g., `login_screen.dart`), PascalCase for classes.
- **No External APIs**: Pure frontend; authentication logic is TODO (see `_handleLogin` in `login_screen.dart`).</content>
<parameter name="filePath">c:\Projects\ProjEx\projex\.github\copilot-instructions.md