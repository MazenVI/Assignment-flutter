# Flutter Navigation Assignment

A small Flutter application with three pages — **Home**, **About** and **Contact** — built to demonstrate multi-page navigation, layout widgets, images, icons and a custom theme.

![Home page](docs/screenshots/home.png)

## Features

| Requirement | Where it is implemented |
| --- | --- |
| 3 pages: Home, About, Contact | `lib/screens/` |
| Home → About button | "Go to About" button on the Home page |
| About → Contact button | "Go to Contact" button on the About page |
| Page name displayed on each page | `PageHeading` widget on every page |
| Image on the Home page | `assets/images/home_banner.png` |
| At least one icon | Icons in every `AppBar`, heading, button and list tile |
| `Scaffold` + `AppBar` + layout widgets | Shared `AppPageScaffold` (`Scaffold`, `AppBar`, `SafeArea`, `SingleChildScrollView`, `Column`, `Row`, `Wrap`, `Card`-style containers) |
| Working navigation | Named routes in `lib/routes/app_routes.dart` |
| Well-organized code | Separate folders for screens, widgets, theme and routes |
| **Bonus:** bottom navigation bar | `BottomNavigationBar` in `AppPageScaffold` |
| **Bonus:** custom theme | `lib/theme/app_theme.dart` (Material 3, seeded colour scheme) |

## Screenshots

| About | Contact |
| --- | --- |
| ![About page](docs/screenshots/about.png) | ![Contact page](docs/screenshots/contact.png) |

## Project structure

```
lib/
├── main.dart                  # Entry point
├── app.dart                   # MaterialApp, theme and named routes
├── routes/
│   └── app_routes.dart        # Route name constants
├── screens/
│   ├── home_page.dart         # Home page (image + Home → About)
│   ├── about_page.dart        # About page (About → Contact)
│   └── contact_page.dart      # Contact page (contact details)
├── theme/
│   └── app_theme.dart         # Custom Material 3 theme
└── widgets/
    ├── app_page_scaffold.dart # Shared Scaffold + AppBar + BottomNavigationBar
    ├── page_heading.dart      # Icon + page name + subtitle
    └── section_card.dart      # Reusable content card
```

## Navigation

| From | Action | To |
| --- | --- | --- |
| Home | "Go to About" button | About |
| About | "Go to Contact" button | Contact |
| Any page | Bottom navigation bar | Home / About / Contact |
| Contact | "Back to Home" button | Home |

Routes are declared in `lib/routes/app_routes.dart` and registered in `lib/app.dart`.

## Getting started

```bash
# Install dependencies
flutter pub get

# Run the app (pick a device, e.g. chrome or windows)
flutter run -d chrome
```

## Tests

Widget tests cover the page content and every navigation path:

```bash
flutter test
```

## Built with

- Flutter 3.47 / Dart 3.13
- Material 3
