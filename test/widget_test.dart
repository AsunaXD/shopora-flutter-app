import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:demo/app/cart_screen/provider.dart';
import 'package:demo/app/home_screen/provider.dart';
import 'package:demo/constants/app_constants.dart';
import 'package:demo/constants/app_formatters.dart';
import 'package:demo/main.dart';
import 'package:demo/widgets/shop_bottom_bar.dart';
import 'package:material_ui/material_ui.dart';

List<Product> _sampleProducts() => List.generate(
      10,
      (i) => Product(
        id: i + 1,
        title: i == 0 ? 'Fjallraven Backpack' : 'Product Item ${i + 1}',
        price: i < 4 ? 29.99 : 120.0,
        description: 'Sample description $i',
        category: i.isEven ? "men's clothing" : 'jewelery',
        image: 'https://example.com/item_$i.png',
        rating: ProductRating(rate: i < 3 ? 4.6 : 3.2, count: 100 + i),
      ),
    );

class _FakeHomeService extends HomeService {
  _FakeHomeService(this._items) : super(Dio());

  final List<Product> _items;

  @override
  Future<List<Product>> fetchProducts() async => _items;
}

void main() {
  testWidgets('Splash navigates to demo login and Skip opens Home',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeServiceProvider
              .overrideWithValue(_FakeHomeService(_sampleProducts())),
        ],
        child: const ShopDemoApp(),
      ),
    );

    expect(find.text('Get Started'), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();

    expect(find.text('#SpecialForYou'), findsOneWidget);
    expect(find.text('Popular Products'), findsOneWidget);
    expect(find.text('Fjallraven Backpack'), findsOneWidget);

    // Persistent bottom navbar stays visible across Home, Saved, Cart, Account
    await tester.tap(find.byIcon(Icons.favorite_border_rounded).last);
    await tester.pumpAndSettle();
    expect(find.text('Saved Items (0)'), findsOneWidget);
    expect(find.byType(ShopBottomBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined).last);
    await tester.pumpAndSettle();
    expect(find.text('My Cart'), findsOneWidget);
    expect(find.byType(ShopBottomBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline_rounded).last);
    await tester.pumpAndSettle();
    expect(find.text('Account'), findsWidgets);
    expect(find.text('Demo Account'), findsOneWidget);
    expect(find.byType(ShopBottomBar), findsOneWidget);
  });

  test('HomeController filters, searches, toggles wishlist, and paginates',
      () async {
    final container = ProviderContainer(
      overrides: [
        homeServiceProvider
            .overrideWithValue(_FakeHomeService(_sampleProducts())),
      ],
    );
    addTearDown(container.dispose);

    final notifier = container.read(homeControllerProvider.notifier);
    await notifier.loadProducts();

    // Progressive paging starts with pageSize (6) items
    var state = container.read(homeControllerProvider);
    expect(state.products.length, 10);
    expect(state.visibleProducts.length, HomeState.pageSize);
    expect(state.hasMoreProducts, true);

    await notifier.loadMoreProducts();
    state = container.read(homeControllerProvider);
    expect(state.visibleProducts.length, 10);
    expect(state.hasMoreProducts, false);

    // Search query
    notifier.updateSearchQuery('backpack');
    expect(container.read(homeControllerProvider).filteredProducts.length, 1);

    // Category filter
    notifier.updateSearchQuery('');
    notifier.selectCategory('jewelery');
    expect(container.read(homeControllerProvider).filteredProducts.length, 5);

    // Filter chip
    notifier.selectCategory('all');
    notifier.selectFilterChip(ProductFilterChip.topRated);
    expect(container.read(homeControllerProvider).filteredProducts.length, 3);

    notifier.selectFilterChip(ProductFilterChip.under50);
    expect(container.read(homeControllerProvider).filteredProducts.length, 4);

    // Wishlist toggle
    notifier.toggleWishlist(1);
    expect(container.read(homeControllerProvider).wishlistIds.contains(1), true);
    notifier.toggleWishlist(1);
    expect(container.read(homeControllerProvider).wishlistIds.contains(1), false);
  });

  test('CartController adds, increments, decrements, applies promo, and totals',
      () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final sample = _sampleProducts().first.copyWithPrice(50.0);

    final notifier = container.read(cartControllerProvider.notifier);
    notifier.addProduct(sample, selectedSize: 'M');
    expect(container.read(cartControllerProvider).totalQuantity, 1);
    expect(container.read(cartControllerProvider).subtotal, 50.0);
    expect(container.read(cartControllerProvider).shippingFee,
        AppConstants.standardShippingFee);

    final key = container.read(cartControllerProvider).items.first.key;
    notifier.incrementQuantity(key);
    expect(container.read(cartControllerProvider).totalQuantity, 2);
    expect(container.read(cartControllerProvider).subtotal, 100.0);
    expect(container.read(cartControllerProvider).shippingFee, 0.0);

    final applied = notifier.applyPromoCode('SAVE10');
    expect(applied, true);
    expect(container.read(cartControllerProvider).discount, 10.0);
    expect(container.read(cartControllerProvider).total, 90.0);

    notifier.decrementQuantity(key);
    expect(container.read(cartControllerProvider).totalQuantity, 1);

    notifier.removeItem(key);
    expect(container.read(cartControllerProvider).isEmpty, true);
  });

  test('AppFormatters formats currency consistently', () {
    expect(AppFormatters.formatCurrency(109.95), '\$109.95');
    expect(AppFormatters.formatCurrency(0), '\$0.00');
    expect(
      AppFormatters.formatCurrency(10, showNegative: true),
      '-\$10.00',
    );
  });
}

extension on Product {
  Product copyWithPrice(double newPrice) => Product(
        id: id,
        title: title,
        price: newPrice,
        description: description,
        category: category,
        image: image,
        rating: rating,
      );
}
