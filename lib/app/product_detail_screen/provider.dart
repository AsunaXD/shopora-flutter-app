import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../provider/dio_client.dart';
import 'service.dart';
import 'state.dart';

export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
ProductDetailService productDetailService(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ProductDetailService(dio);
}

@riverpod
class ProductDetailController extends _$ProductDetailController {
  @override
  ProductDetailState build(int productId) => const ProductDetailState();

  void selectSize(String size) {
    state = state.copyWith(selectedSize: size);
  }

  void selectColor(int index) {
    state = state.copyWith(selectedColorIndex: index);
  }

  void incrementQuantity() {
    state = state.copyWith(quantity: state.quantity + 1);
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      state = state.copyWith(quantity: state.quantity - 1);
    }
  }

  void toggleDescription() {
    state = state.copyWith(descriptionExpanded: !state.descriptionExpanded);
  }
}
