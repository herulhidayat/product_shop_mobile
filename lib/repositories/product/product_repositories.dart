import 'package:mobile_app_product/models/product_model.dart';
import 'package:mobile_app_product/repositories/product/product_services.dart';

class ProductRepository {
  ProductRepository({required ProductServices remoteProductServices})
      : _remoteProductServices = remoteProductServices;

  final ProductServices _remoteProductServices;

  Future<List<ProductModel>> fetchProducts({
    required int per_page,
    required int page,
  }) async {
    return await _remoteProductServices.fetchProducts(per_page: per_page, page: page);
  }

  Future<ProductModel?> createProduct(ProductModel product) async {
    return await _remoteProductServices.createProduct(product);
  }

  Future<ProductModel?> updateProduct(ProductModel product) async {
    return await _remoteProductServices.updateProduct(product);
  }

  Future<bool> deleteProduct(String id) async {
    return await _remoteProductServices.deleteProduct(id);
  }
}
