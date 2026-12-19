import 'product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
    this.selectedSize,
    this.selectedColorName,
  });

  final Product product;
  final int quantity;
  final String? selectedSize;
  final String? selectedColorName;

  /// Unique key combining product ID and selected variant options.
  String get key =>
      '${product.id}_${selectedSize ?? 'std'}_${selectedColorName ?? 'std'}';

  double get lineTotal => product.price * quantity;

  String get variantLabel {
    final parts = <String>[
      if (selectedSize != null && selectedSize!.isNotEmpty) 'Size: $selectedSize',
      if (selectedColorName != null && selectedColorName!.isNotEmpty)
        selectedColorName!,
    ];
    return parts.isEmpty ? product.displayCategory : parts.join(' • ');
  }

  CartItem copyWith({
    Product? product,
    int? quantity,
    String? selectedSize,
    String? selectedColorName,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColorName: selectedColorName ?? this.selectedColorName,
    );
  }
}
