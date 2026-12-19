import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/order.dart';

part 'order_history_provider.g.dart';

/// Stores orders placed during the current app session so the Account tab
/// can display real recent order history and reopen order receipts.
@Riverpod(keepAlive: true)
class OrderHistory extends _$OrderHistory {
  @override
  List<PlacedOrder> build() => const [];

  void addOrder(PlacedOrder order) {
    state = [order, ...state];
  }

  void clear() {
    state = const [];
  }
}
