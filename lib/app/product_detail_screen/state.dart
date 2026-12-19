class ProductDetailState {
  const ProductDetailState({
    this.selectedSize = 'M',
    this.selectedColorIndex = 0,
    this.quantity = 1,
    this.descriptionExpanded = false,
  });

  final String selectedSize;
  final int selectedColorIndex;
  final int quantity;
  final bool descriptionExpanded;

  ProductDetailState copyWith({
    String? selectedSize,
    int? selectedColorIndex,
    int? quantity,
    bool? descriptionExpanded,
  }) {
    return ProductDetailState(
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      quantity: quantity ?? this.quantity,
      descriptionExpanded: descriptionExpanded ?? this.descriptionExpanded,
    );
  }
}
