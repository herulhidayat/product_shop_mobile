import 'package:mobile_app_product/models/product_model.dart';

abstract class ProductServices {
  Future<List<ProductModel>> fetchProducts({
    required int per_page,
    required int page,
  }) async {
    throw UnimplementedError();
  }

  Future<ProductModel?> createProduct(ProductModel product) async {
    throw UnimplementedError();
  }

  Future<ProductModel?> updateProduct(ProductModel product) async {
    throw UnimplementedError();
  }

  Future<bool> deleteProduct(String id) async {
    throw UnimplementedError();
  }
}
