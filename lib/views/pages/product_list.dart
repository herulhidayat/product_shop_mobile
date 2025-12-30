import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_product/view_model/product_view_model.dart';
import 'package:mobile_app_product/views/routes/constant.dart';
import 'package:mobile_app_product/views/widgets/filter.dart';
import 'package:mobile_app_product/views/widgets/long_product_card.dart';
import 'package:provider/provider.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  // final List<Product> _products = List<Product>.generate(
  //   5,
  //   (index) => const Product(
  //     name: 'Meja Makan Kayu Jati',
  //     price: 3400000,
  //     category: 'Meja',
  //     stock: 2,
  //     statusLabel: 'Menipis',
  //     statusColor: Color(0xFFFFA100),
  //   ),
  // );
  final scrollController = ScrollController();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<ProductViewModel>(context, listen: false).getProductList();
    });
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        Provider.of<ProductViewModel>(context, listen: false).loadMoreProduct();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF7A00),
        foregroundColor: Colors.white,
        onPressed: () {
          context.push(productAddPath);
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<ProductViewModel>(
        builder: (context, productViewModel, _) {
          return SafeArea(
            child: Column(
              children: [
                FilterWidget(),
                Expanded(
                  child: ColoredBox(
                    color: theme.colorScheme.surfaceBright, // pilih warna yang kamu mau
                    child: ListView.separated(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(0, 16, 0, 100),
                      itemBuilder: (context, index) {
                        var product = productViewModel.listProduct[index];
                        return ProductCard(
                          key: ValueKey(product.id),
                          product: product,
                          theme: theme,
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemCount: productViewModel.listProduct.length,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      )
    );
  }
}

