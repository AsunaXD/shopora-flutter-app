// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_history_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Stores orders placed during the current app session so the Account tab
/// can display real recent order history and reopen order receipts.

@ProviderFor(OrderHistory)
final orderHistoryProvider = OrderHistoryProvider._();

/// Stores orders placed during the current app session so the Account tab
/// can display real recent order history and reopen order receipts.
final class OrderHistoryProvider
    extends $NotifierProvider<OrderHistory, List<PlacedOrder>> {
  /// Stores orders placed during the current app session so the Account tab
  /// can display real recent order history and reopen order receipts.
  OrderHistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'orderHistoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$orderHistoryHash();

  @$internal
  @override
  OrderHistory create() => OrderHistory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<PlacedOrder> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<PlacedOrder>>(value),
    );
  }
}

String _$orderHistoryHash() => r'f3e4bb01b73e0eff54671e089d1ccdf0ffea2764';

/// Stores orders placed during the current app session so the Account tab
/// can display real recent order history and reopen order receipts.

abstract class _$OrderHistory extends $Notifier<List<PlacedOrder>> {
  List<PlacedOrder> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<PlacedOrder>, List<PlacedOrder>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<PlacedOrder>, List<PlacedOrder>>,
              List<PlacedOrder>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
