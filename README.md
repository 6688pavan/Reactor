
  # FloodLink Responder Interface Design

  This is a code bundle for FloodLink Responder Interface Design. The original project is available at https://www.figma.com/design/x6a88jIY2gH8yBiBpj4KpT/FloodLink-Responder-Interface-Design.

  ## Running the code

  Run `npm i` to install the dependencies.

  Run `npm run dev` to start the development server.
  
# Flutter Conversion Guide

This guide explains the exact process for porting this app from React (as structured in `src/components` and based on Figma) to Flutter. It matches every UI element, navigation flow, and screen feature.

## Directory Mapping
- `src/components/` maps to `/lib/views/` and `/lib/widgets/` in Flutter.
- Common React components cards, buttons, toggles, progress, etc. → `/lib/widgets/`
- Pages/screens in React become `/lib/views/[screen_name]_view.dart`.
- Models go in `/lib/models/`.
- Theme/colors: `/lib/themes/`.

## Flutter Project Structure

/lib
  main.dart
  /models
    user.dart, mission.dart, ...
  /views
    home_view.dart, map_view.dart, ai_match_view.dart, ...
  /widgets
    bottom_nav_bar.dart, match_card.dart, ...
  /themes
    app_colors.dart, app_theme.dart

## Matching Elements
- Use `Scaffold`, `BottomNavigationBar` for bottom nav
- Translate each React page/screen into a single stateful/stateless widget (file)
- Each "Card", "Badge", or custom element should become a Dart widget (`/widgets/` directory)
- Use `ListView` for lists, `ExpansionTile` for expandable cards, etc.
- For icons, use [lucide_icons](https://pub.dev/packages/lucide_icons) or substitute with [Material Icons](https://api.flutter.dev/flutter/material/Icons-class.html).
- Progress: use `LinearProgressIndicator` and style with Container for custom colors.

## Theming
- Use the color palette from Figma; place all main colors in `/themes/app_colors.dart`
- Global ThemeData in `main.dart` (supporting both light and dark)

## Navigation
- Use a `Navigator` stack for modal/detail flows (victim details, verification, dialogs, etc.).

## Development Tips
- Port static props/mock data first, then connect to real data sources as needed.
- Use Flutter packages (`badges`, `lucide_icons`, `google_maps_flutter`, etc.) for extra features
- Develop one screen at a time.~

---
  