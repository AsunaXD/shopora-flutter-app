# Shopora – Flutter E-Commerce App

I built **Shopora** in Flutter for a technical assignment. It pulls real product data from the [FakeStore API](https://fakestoreapi.com/products) and walks through the full shopping flow: browsing, searching, saving favorites, managing a cart, and placing a demo order.

It uses **Riverpod** (with code generation), **Dio**, **GoRouter**, and **Flutter ScreenUtil**.

---

## Features

- **Splash & Demo Login**
  - 2-second splash screen with custom assets (`splash.png`, `logo.png`).
  - Demo login pre-filled with `111111` — you can enter any value or tap **Skip** to jump straight in.

- **Home (Product Listing)**
  - Responsive 2-column product grid backed by the FakeStore API.
  - Search by product name, description, or category.
  - Category icons (`All`, `Men's`, `Women's`, `Jewelry`, `Tech`) and quick filter chips (`Top Rated`, `Under $50`, `Best Value`).
  - Pull-to-refresh, wishlist toggle, quick add-to-cart, and automatic load-more as you scroll.

- **Product Details**
  - Product photo, rating, review count, and expandable description.
  - Size picker (for clothing), color swatches, quantity stepper, and pinned **Total + Add to Cart** bar.

- **Shopping Cart**
  - Shared state across the whole app using Riverpod.
  - Add, remove, and increase/decrease quantities.
  - Free shipping indicator over `$100` and promo code `SAVE10` for 10% off.

- **Checkout & Order Confirmation**
  - Validated form for Full Name, Email, Phone, Address, City, and ZIP code.
  - Address type (`Home` / `Office`) and payment method options (`Credit Card`, `Debit Card`, `Cash on Delivery`).
  - Simulated order placement with a generated order ID (`#SD-XXXXXX`).

- **Saved & Account**
  - Persistent bottom navigation bar across **Home**, **Saved**, **Cart**, and **Account**.
  - View saved wishlist items and revisit any orders placed during your session.
  - One-tap promo reward (`SAVE10`) and a clean **Log Out** confirmation dialog.

---

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter & Dart | Cross-platform UI |
| Riverpod & Annotations | State management and provider generation |
| Dio | HTTP client, timeouts, and error handling |
| GoRouter | Navigation and persistent bottom bar shell |
| Flutter ScreenUtil | Responsive layout sizing |
| Flutter SVG | SVG asset support |
| FakeStore API | Product catalog API |

---

## Project Structure

```text
assets/
  logo.png
  splash.png
  login.png

lib/
  main.dart

  app/
    main_shell/                 # Persistent bottom nav wrapper
    splash_screen/              # state, service, provider, view
    login_screen/
    home_screen/                # + widgets/ folder
    product_detail_screen/
    wishlist_screen/
    cart_screen/
    checkout_screen/
    order_confirmation_screen/
    account_screen/

  constants/
    app_colors.dart
    app_constants.dart
    app_formatters.dart
    app_images.dart
    app_spacing.dart
    app_text_styles.dart
    app_theme.dart
    constants.dart

  models/
    product.dart
    cart_item.dart
    order.dart

  provider/
    dio_client.dart
    order_history_provider.dart

  routes/
    app_router.dart
    app_routes.dart
    navigation_extensions.dart
    routes.dart

  widgets/
    shop_bottom_bar.dart
    product_network_image.dart
    quantity_stepper.dart
    summary_row.dart
    empty_state_view.dart
    circle_icon_button.dart
    widgets.dart
```

Each screen keeps its UI (`view.dart`), state (`state.dart`), API calls (`service.dart`), and business logic (`provider.dart`) separated inside its own folder.

---

## API Setup

Product data comes from the FakeStore API:

- **Base URL:** `https://fakestoreapi.com`
- **Endpoint:** `GET /products`

Dio is configured once in `lib/provider/dio_client.dart` with the base URL, 30-second timeouts, debug logging, and centralized error handling. Individual services only pass relative endpoint paths.

---

## Getting Started

Make sure you have Flutter, Dart, and an emulator or physical device ready.

```bash
# 1. Clone the repo
git clone https://github.com/AsunaXD/shopora-flutter-app.git
cd shopora-flutter-app

# 2. Install dependencies
flutter pub get

# 3. Generate Riverpod files (if you edit @riverpod code)
dart run build_runner build

# 4. Run the app
flutter run
```

---

## Tests & Release APK

```bash
flutter analyze
flutter test
flutter build apk --release
```

After building, you can grab the APK here:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Notes

- Login is a demo flow — no real authentication backend is connected.
- Splash delay, login, and checkout order placement use short `Future.delayed` mocks.
- No real payment gateway is used; placed orders are stored locally for the current app session.
- **Promo code:** Try `SAVE10` in the cart for 10% off.

---

## Author

**Mohd Owais Khan**  
Flutter Developer  
Built for a Flutter Developer technical assignment.
