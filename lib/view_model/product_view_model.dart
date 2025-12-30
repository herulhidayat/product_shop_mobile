import 'package:flutter/material.dart';
import 'package:mobile_app_product/models/product_model.dart';
import 'package:mobile_app_product/repositories/product/product_repositories.dart';

class ProductViewModel extends ChangeNotifier {
  ProductViewModel({required ProductRepository productRepository})
      : _productRepository = productRepository;

  final ProductRepository _productRepository;

  List<ProductModel> listProduct = <ProductModel>[];

  bool loadingOnGetList = false;
  bool loadingOnCreate = false;
  bool loadingOnUpdate = false;
  bool loadingOnDelete = false;

  int per_page = 20;
  bool hasMore = true;

  Future<void> getProductList() async {
    loadingOnGetList = true;
    notifyListeners();
    final result =
        await _productRepository.fetchProducts(per_page: per_page, page: 1);
    if (result.length < per_page) {
      hasMore = false;
    }
    listProduct = result;
    loadingOnGetList = false;
    notifyListeners();
  }

  Future<void> loadMoreProduct() async {
    if (!hasMore || loadingOnGetList) {
      return;
    }
    final result = await _productRepository.fetchProducts(
      per_page: per_page,
      page: (listProduct.isEmpty ? 1 : (listProduct.length ~/ per_page)).clamp(1, double.infinity).toInt(),
    );
    if (result.length < per_page) {
      hasMore = false;
    }
    listProduct.addAll(result);
    notifyListeners();
  }

  Future<void> refreshProductList() async {
    hasMore = true;
    await getProductList();
  }

  Future<void> addProduct(
    ProductModel product, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnCreate = true;
    notifyListeners();
    final result = await _productRepository.createProduct(product);
    if (result != null) {
      listProduct.insert(0, result);
      onSuccess();
    } else {
      onError();
    }
    loadingOnCreate = false;
    notifyListeners();
  }

  Future<void> updateProduct(
    ProductModel product, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnUpdate = true;
    notifyListeners();
    final result = await _productRepository.updateProduct(product);
    if (result != null) {
      final index = listProduct.indexWhere((item) => item.id == product.id);
      if (index != -1) {
        listProduct[index] = result;
      }
      onSuccess();
    } else {
      onError();
    }
    loadingOnUpdate = false;
    notifyListeners();
  }

  Future<void> deleteProduct(
    String id, {
    required VoidCallback onSuccess,
    required VoidCallback onError,
  }) async {
    loadingOnDelete = true;
    notifyListeners();
    final result = await _productRepository.deleteProduct(id);
    if (result) {
      listProduct.removeWhere((item) => item.id == id);
      onSuccess();
    } else {
      onError();
    }
    loadingOnDelete = false;
    notifyListeners();
  }

  ProductModel selectProductEdit(String id) {
    return listProduct.singleWhere((item) => item.id == id);
  }
}
