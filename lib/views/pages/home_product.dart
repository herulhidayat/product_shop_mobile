import 'package:flutter/material.dart';
import 'package:mobile_app_product/view_model/product_view_model.dart';
import 'package:mobile_app_product/views/widgets/filter.dart';
import 'package:mobile_app_product/views/widgets/long_product_card.dart';
import 'package:provider/provider.dart';

class HomeProductPage extends StatefulWidget {
  const HomeProductPage({super.key});

  @override
  State<HomeProductPage> createState() => _HomeProductPageState();
}

class _HomeProductPageState extends State<HomeProductPage> {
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

