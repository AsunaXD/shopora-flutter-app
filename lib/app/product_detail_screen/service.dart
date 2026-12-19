import 'package:dio/dio.dart';

import '../../constants/app_constants.dart';
import '../../models/product.dart';
import '../../provider/dio_client.dart';

/// Fetches a single product by ID when navigated via deep link (without `extra`).
class ProductDetailService {
  ProductDetailService(this._dio);

  final Dio _dio;

  Future<Product> fetchProductById(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${AppConstants.productsEndpoint}/$id',
      );
      return Product.fromJson(response.data ?? const {});
    } catch (e) {
      throw ApiException(mapDioErrorToMessage(e));
    }
  }
}
