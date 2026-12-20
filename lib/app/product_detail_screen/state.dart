/// Pure immutable state holder for Product Details screen (variables only).
class ProductDetailState {
  const ProductDetailState({
    this.selectedSize = 'M',
    this.selectedColorIndex = 0,
    this.selectedColorName = 'Coral',
    this.quantity = 1,
    this.totalPrice = 0.0,
    this.descriptionExpanded = false,
  });

  final String selectedSize;
  final int selectedColorIndex;
  final String selectedColorName;
  final int quantity;
  final double totalPrice;
  final bool descriptionExpanded;

  ProductDetailState copyWith({
    String? selectedSize,
    int? selectedColorIndex,
    String? selectedColorName,
    int? quantity,
    double? totalPrice,
    bool? descriptionExpanded,
  }) {
    return ProductDetailState(
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      selectedColorName: selectedColorName ?? this.selectedColorName,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
    );
  }
}
