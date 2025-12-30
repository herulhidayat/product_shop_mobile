import 'dart:convert';

import 'package:mobile_app_product/models/product_model.dart';
import 'package:mobile_app_product/repositories/product/product_services.dart';
import 'package:mobile_app_product/services/api_client.dart';

class RemoteProductServices implements ProductServices {
  RemoteProductServices({required ApiClient apiClient})
      : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<ProductModel>> fetchProducts({
    required int per_page,
    required int page,
  }) async {
    try {
      final response = await _apiClient.getResponse(
        '/products?per_page=$per_page&page=$page',
      );
      if (response.statusCode != 200) {
        return <ProductModel>[];
      }
      final result = jsonDecode(response.body) as Map<String, dynamic>;
      final products = result['items'] as List<dynamic>? ?? <dynamic>[];
      return products
          .map<ProductModel>(
            (dynamic item) => ProductModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList();
    } catch (_) {
      return <ProductModel>[];
    }
  }

  @override
  Future<ProductModel?> createProduct(ProductModel product) async {
    try {
      final response = await _apiClient.postResponse(
        '/products/add',
        body: jsonEncode(product.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return _parseProductOrFallback(result, product);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<ProductModel?> updateProduct(ProductModel product) async {
    try {
      final response = await _apiClient.putResponse(
        '/products/${product.id}',
        body: jsonEncode(product.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return _parseProductOrFallback(result, product);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> deleteProduct(String id) async {
    try {
      final response = await _apiClient.deleteResponse('/products/$id');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (_) {
      return false;
    }
  }

  ProductModel _parseProductOrFallback(
    Map<String, dynamic> data,
    ProductModel fallback,
  ) {
    try {
      return ProductModel.fromJson(data);
    } catch (_) {
      return fallback;
    }
  }
}
