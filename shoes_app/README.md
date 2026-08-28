# Shoes App

Shoes App is a Flutter shopping experience for browsing a small shoe catalog,
opening product details, selecting a size, and managing a local shopping cart.
The catalog and cart are currently kept in memory, so the project is useful as
a focused example of Flutter layouts, navigation, and Provider state
management.

## Features

- Responsive product catalog using a grid on wider screens and a single column
	on narrow screens.
- Product cards with product name, price, and image.
- Product details screen with available sizes.
- Size validation before a product can be added to the cart.
- Cart screen with product image, selected size, and remove confirmation.
- Brand filter chips for All, Addidas, Nike, and Bata.
- Local shoe images and the Lato font bundled as Flutter assets.

## User Workflow

```text
Launch app
		|
		v
Browse Shoes Collection
		|
		+--> Choose a brand filter
		|
		+--> Tap a product
						 |
						 v
			 Product Details
						 |
						 +--> Select size 8, 9, 10, or 11
						 |       |
						 |       +--> Add To Cart --> cart is updated
						 |
						 +--> Without a size --> validation message
		|
		v
Open cart tab
		|
		+--> Review products and selected sizes
		|
		+--> Delete a product --> confirm removal
```

### Browse and add a product

1. Start the app on the **Shoes Collection** screen.
2. Select a brand chip to choose a catalog view.
3. Tap a product card to open **Details**.
4. Select an available size.
5. Tap **Add To Cart**. A confirmation message appears after the item is
	 added.

The app displays a validation message if **Add To Cart** is tapped before a
size is selected.

### Review and remove cart items

1. Tap the shopping cart icon in the bottom navigation bar.
2. Review each item and its selected size.
3. Tap the delete icon beside an item.
4. Choose **Yes** to remove it, or **No** to keep it.

## Project Structure

```text
lib/
├── main.dart                      App entry point, theme, and Provider setup
├── global_variables.dart           In-memory product catalog
├── pages/
│   ├── home_screen.dart            Catalog/cart tabs and bottom navigation
│   ├── product_details_page.dart   Size selection and add-to-cart flow
│   └── card_page.dart              Cart listing and item removal
├── providers/
│   └── card_provider.dart          ChangeNotifier cart state
├── widgets/
│   ├── product_card.dart           Reusable product card
│   └── product_list.dart           Search/filter header and product grid
└── images/                         Shoe image assets

assets/
└── fonts/                          Lato font files
```

## Architecture and Data Flow

- `ShoppingApp` creates a `ChangeNotifierProvider` for `CardProvider`.
- `ProductList` reads products from `global_variables.dart` and navigates to
	`ProductDetailsPage` with the selected product map.
- `ProductDetailsPage` stores the selected size locally. On confirmation it
	creates a cart item and calls `CardProvider.addProduct`.
- `CardProvider` owns the cart list and calls `notifyListeners()` after an add
	or remove operation.
- `CardPage` listens to `CardProvider` and rebuilds when the cart changes.
- `HomeScreen` keeps both catalog and cart pages alive with `IndexedStack` and
	changes the visible page through bottom navigation.

There is no backend, login, checkout, payment integration, or local
persistence. Restarting the application clears the cart.

## Requirements

- Flutter SDK with Dart 3.7.0 or newer.
- A configured Flutter target such as Android, iOS, macOS, Linux, Windows, or
	Web.
- An emulator, simulator, connected device, or desktop runtime for launching
	the app.

Check the local setup with:

```bash
flutter doctor
flutter --version
```

## Installation

From the project directory:

```bash
flutter pub get
```

This installs the declared dependencies, including `provider`,
`cupertino_icons`, and the Flutter testing and lint packages.

## Run the App

List available devices:

```bash
flutter devices
```

Run on the default connected device:

```bash
flutter run
```

Run on a specific device:

```bash
flutter run -d <device-id>
```

Useful examples include:

```bash
flutter run -d chrome
flutter run -d windows
```

## Development Workflow

1. Pull the latest code and open the repository in VS Code or Android Studio.
2. Run `flutter pub get` after changing dependencies.
3. Start a target with `flutter run`.
4. Implement UI changes in `lib/pages` or `lib/widgets`.
5. Update shared cart behavior in `lib/providers/card_provider.dart`.
6. Add or update catalog data in `lib/global_variables.dart`.
7. Run formatting and static analysis before submitting changes.
8. Run the test suite on a configured Flutter environment.

Recommended verification commands:

```bash
dart format lib test
flutter analyze
flutter test
```

## Adding a Product

Add a map to the `products` list in `lib/global_variables.dart` with the same
fields as the existing products:

```dart
{
	'id': '6',
	'title': 'Men\'s Example Shoes',
	'price': 39.99,
	'sizes': [8, 9, 10, 11],
	'imgUrl': 'lib/images/shoes_7.jpg',
	'company': 'Example',
},
```

Then complete both of these steps:

1. Add the image file under `lib/images/`.
2. Register the image path in the `assets` section of `pubspec.yaml`.

Run `flutter pub get` after changing `pubspec.yaml`.

## Known Limitations

- The search field is present visually but does not currently filter products.
- Brand chips are present, but the current product grid still renders the full
	catalog regardless of the selected chip.
- Cart contents are not persisted between launches.
- Duplicate products can be added as separate cart entries.
- There is no checkout or total-price calculation.
- Product data uses untyped maps and is maintained locally in source code.
- The starter widget test still references the default `MyApp` counter example;
	it should be updated to test `ShoppingApp` and the shoe-shopping workflow.

## Dependency Summary

| Package | Purpose |
| --- | --- |
| `flutter` | Flutter framework and Material UI |
| `provider` | Reactive cart state management |
| `cupertino_icons` | Cupertino icon font support |
| `flutter_test` | Widget and unit testing |
| `flutter_lints` | Recommended Dart and Flutter lint rules |

## Useful References

- [Flutter documentation](https://docs.flutter.dev/)
- [Flutter cookbook](https://docs.flutter.dev/cookbook)
- [Provider package](https://pub.dev/packages/provider)
- [Flutter testing documentation](https://docs.flutter.dev/testing)
