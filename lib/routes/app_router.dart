import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../app/account_screen/view.dart';
import '../app/cart_screen/view.dart';
import '../app/checkout_screen/view.dart';
import '../app/home_screen/view.dart';
import '../app/login_screen/view.dart';
import '../app/main_shell/view.dart';
import '../app/order_confirmation_screen/view.dart';
import '../app/product_detail_screen/view.dart';
import '../app/splash_screen/view.dart';
import '../app/wishlist_screen/view.dart';
import '../models/order.dart';
import '../models/product.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splashPath,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        name: AppRoutes.splashName,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutes.loginPath,
        name: AppRoutes.loginName,
        builder: (context, state) => const LoginView(),
      ),
      // Persistent bottom-nav shell across main tabs
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homePath,
                name: AppRoutes.homeName,
                builder: (context, state) => const HomeView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.wishlistPath,
                name: AppRoutes.wishlistName,
                builder: (context, state) => const WishlistView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cartPath,
                name: AppRoutes.cartName,
                builder: (context, state) => const CartView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.accountPath,
                name: AppRoutes.accountName,
                builder: (context, state) => const AccountView(),
              ),
            ],
          ),
        ],
      ),
      // Full-screen routes displayed above the bottom navigation shell
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.productDetailPath,
        name: AppRoutes.productDetailName,
        builder: (context, state) {
          final product = state.extra;
          if (product is Product) {
            return ProductDetailView(product: product);
          }
          return const Scaffold(
            body: Center(child: Text('Product not found.')),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.checkoutPath,
        name: AppRoutes.checkoutName,
        builder: (context, state) => const CheckoutView(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.orderConfirmationPath,
        name: AppRoutes.orderConfirmationName,
        redirect: (context, state) =>
            state.extra is PlacedOrder ? null : AppRoutes.homePath,
        builder: (context, state) =>
            OrderConfirmationView(order: state.extra as PlacedOrder),
      ),
    ],
  );
}
