# Shopora

A Flutter e-commerce demo app built for a technical assignment using **Riverpod**, **Dio**, **GoRouter**, **ScreenUtil**, and the [FakeStore API](https://fakestoreapi.com/products).

## Features

- **Product Listing:** 2-column grid with live search, category filter, wishlist toggle, and scroll-to-load-more.
- **Product Details:** Image, rating, expandable description, size/color selection, quantity stepper, and Add to Cart.
- **Cart:** Shared state across screens, quantity controls, remove item, free shipping over `$100`, and promo code `SAVE10` (10% off).
- **Checkout & Orders:** Validated checkout form, payment option selection, mock order placement, and session order history in **Account**.
- **Demo Login:** Pre-filled with `111111` — enter anything or tap **Skip**.

## Setup & Run

```bash
git clone https://github.com/AsunaXD/shopora-flutter-app.git
cd shopora-flutter-app
flutter pub get
dart run build_runner build
flutter run
```

## Build APK & Test

```bash
flutter analyze
flutter test
flutter build apk --release
```

Download the latest release APK: [app-release.apk](https://github.com/AsunaXD/shopora-flutter-app/releases/download/v1.0.0/app-release.apk)

## Notes

- Base URL (`https://fakestoreapi.com`), 30s timeouts, and error handling live in `lib/provider/dio_client.dart`.
- Splash (2s), login, and order placement use mock delays instead of a real backend.

## Author

**Mohd Owais Khan** — Flutter Developer
