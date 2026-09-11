# Shoes App

Tagline: Modern shoe shopping experience built with Flutter

Description:
Shoes App is a sleek Flutter shopping interface for browsing a curated catalog of footwear, viewing product details, choosing a size, and managing a lightweight cart experience. The app focuses on clean UI design, smooth navigation, and state-driven cart behavior using Provider, making it a practical example of a product catalog flow in a mobile-first shopping app.

Tech Stack: Flutter, Dart, Material Design, Provider, Android, iOS, Web, VS Code

Case Study URL: https://example.com/shoes-app-case-study

---

## Overview

This project simulates a modern e-commerce shopping experience for shoes. Users can:

- Browse a product gallery of different shoe styles
- Filter products by brand categories such as Nike, Addidas, and Bata
- Open a detailed product page
- Select an available shoe size
- Add an item to the cart with validation
- Review and remove cart items from the cart tab

The app is intentionally simple and local-only, with product data stored in memory and the cart managed in app state. It is designed to demonstrate a clean Flutter architecture for UI composition, navigation, and state management without a backend.

---

## Core Features

- Responsive shopping layout with a product grid and bottom navigation
- Product cards with image, title, price, and brand information
- Product detail screen with size selection logic
- Validation to prevent adding products without choosing a size
- Cart management with add/remove actions
- In-app snackbar feedback for user actions
- Custom theme using a warm yellow accent and Lato typography
- Local asset support for product images and app fonts

---

## App Workflow

The user flow is designed to mirror a lightweight shopping experience:

```text
Open the app
  |
  v
Home screen loads product catalog
  |
  +--> Browse the collection
  |
  +--> Tap a brand chip to narrow the selection
  |
  +--> Select a product card
          |
          v
      Product Details page
          |
          +--> Pick a size
          |
          +--> Tap Add To Card
                    |
                    +--> Success: product is added to cart
                    |
                    +--> Failure: message prompts user to choose a size
          |
          v
      Open cart tab
          |
          +--> Review selected products and sizes
          |
          +--> Remove an item using the delete action
```

### User Journey

1. Launch the app on the home screen.
2. View the available shoe collection.
3. Select a product card to open its details page.
4. Choose a valid size and tap the add-to-cart button.
5. Navigate to the cart tab to confirm the order summary.
6. Remove items as needed before finishing the checkout flow.

---

## Architecture

The application follows a straightforward state-driven Flutter architecture:

- `main.dart` bootstraps the `ShoppingApp` and wraps the app with a `ChangeNotifierProvider`
- `global_variables.dart` contains the static product catalog data
- `HomeScreen` manages the main tab logic and keeps both the catalog and cart visible via `IndexedStack`
- `ProductDetailsPage` handles size selection and triggers the cart update
- `CardProvider` stores cart items and notifies listeners on changes
- `CardPage` renders the cart UI and responds to state updates
- `widgets` and `pages` organize reusable UI blocks and screen-specific code

This pattern keeps the state centralized and makes the app easy to extend.

---

## Project Structure

```text
shoes_app/
├── android/                  Android project files
├── ios/                      iOS project files
├── lib/
│   ├── global_variables.dart  In-memory shoe catalog data
│   ├── main.dart              App entry point and Provider setup
│   ├── pages/
│   │   ├── card_page.dart    Cart screen UI and delete actions
│   │   ├── home_screen.dart  Bottom navigation and tab switching
│   │   └── product_details_page.dart  Product detail and size selection
│   ├── providers/
│   │   └── card_provider.dart  Cart state and notifications
│   ├── widgets/
│   │   ├── product_card.dart  Reusable product display card
│   │   └── product_list.dart  Catalog list and brand chips
│   └── images/               Local product image assets
├── assets/
│   └── fonts/                Lato font files
├── test/
│   └── widget_test.dart      Default Flutter widget test scaffold
├── analysis_options.yaml     Linting rules
├── pubspec.yaml              Flutter package metadata and dependencies
├── README.md                 Project documentation
├── .gitignore                Git ignore rules
└── vercel.json               Hosting config for deployment contexts
```

---

## Tech Stack

Flutter, Dart, Material Design, Provider, Android, iOS, Web, Custom Asset Management

---

## Requirements

To run this app locally, make sure you have:

- Flutter SDK installed
- Dart SDK included with Flutter
- A configured emulator, simulator, or device
- VS Code or Android Studio for development

Verify your environment with:

```bash
flutter doctor
flutter --version
```

---

## Installation

From the project root:

```bash
cd shoes_app
flutter pub get
```

This install step resolves the dependencies declared in `pubspec.yaml`, including `provider`, `cupertino_icons`, and testing support packages.

---

## Running the App

List available devices:

```bash
flutter devices
```

Run the app on a connected device:

```bash
flutter run
```

Run on a specific target:

```bash
flutter run -d <device-id>
```

Examples:

```bash
flutter run -d chrome
flutter run -d windows
flutter run -d android
```

---

## Development Workflow

1. Open the project in VS Code or Android Studio.
2. Run `flutter pub get` after pulling new code or changing dependencies.
3. Start the app with `flutter run`.
4. Modify screens under `lib/pages` and reusable widgets in `lib/widgets`.
5. Update product data in `lib/global_variables.dart` when changing catalog entries.
6. Adjust cart logic in `lib/providers/card_provider.dart` when adding new behavior.
7. Validate the code with analysis and tests before shipping changes.

Recommended commands:

```bash
dart format lib test
flutter analyze
flutter test
```

---

## Adding or Updating Products

The catalog is stored in `lib/global_variables.dart` as a list of maps. Each item follows a basic product structure like:

```dart
{
  'id': '6',
  'title': 'Men\'s Example Shoes',
  'price': 39.99,
  'sizes': [8, 9, 10, 11],
  'imgUrl': 'lib/images/shoes_7.jpg',
  'company': 'Example',
}
```

To add a new product:

1. Add the product map into the `products` list.
2. Place the image inside `lib/images/`.
3. Ensure the image path is correctly referenced in the asset configuration.
4. Run `flutter pub get` if the asset declarations or dependencies change.

---

## Current Limitations

This app is a UI-focused prototype and has a few intentional limitations:

- The search field is present but not currently functional
- Brand filter chips are visible but the product grid does not fully filter by brand yet
- Cart state is not persisted across app restarts
- Cart entries can be duplicated when the same product is repeatedly added
- There is no checkout or total calculation
- Product data is static and stored locally in source code

These constraints make the project a clean learning example rather than a full production e-commerce application.

---

## Future Enhancements

Potential next steps for this project include:

- Functional product filtering by brand and search query
- Persistent cart storage with shared preferences or database storage
- Quantity management and total price calculation
- Checkout and payment UX
- Product detail animations and carousel views
- Backend-based catalog retrieval and user authentication

---

## Useful Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design](https://m3.material.io/)

---

## Summary

Shoes App is a compact Flutter shopping app that demonstrates product browsing, size-based selection, and cart interaction with clean state management. It is well suited for learning Flutter UI patterns, Provider-based state handling, app navigation, and mobile shopping flow design.
