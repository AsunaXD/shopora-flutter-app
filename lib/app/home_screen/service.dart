import 'package:dio/dio.dart';

import '../../constants/app_constants.dart';
import '../../models/product.dart';
import '../../provider/dio_client.dart';

/// Product API service. Only calls relative endpoint paths;
/// base URL, timeouts (30s), and error mapping live in DioClient.
class HomeService {
  HomeService(this._dio);

  final Dio _dio;

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dio.get<List<dynamic>>(
        AppConstants.productsEndpoint,
      );

      final data = response.data ?? const [];
      return data
          .whereType<Map<String, dynamic>>()
          .map(Product.fromJson)
          .toList();
    } catch (e) {
      throw ApiException(mapDioErrorToMessage(e));
    }
  }
}
