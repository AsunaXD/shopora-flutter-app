import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../widgets/widgets.dart';
import '../cart_screen/provider.dart';
import '../home_screen/provider.dart';

/// Persistent navigation shell keeping [ShopBottomBar] visible across main tabs
/// while preserving each tab's state and scroll position.
class MainShellView extends ConsumerWidget {
  const MainShellView({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartControllerProvider).totalQuantity;
    final wishlistCount = ref.watch(homeControllerProvider).wishlistIds.length;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: ShopBottomBar(
        currentIndex: navigationShell.currentIndex,
        cartCount: cartCount,
        wishlistCount: wishlistCount,
        onTap: _onTap,
      ),
    );
  }
}
