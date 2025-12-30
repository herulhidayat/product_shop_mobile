import 'package:go_router/go_router.dart';
import 'package:mobile_app_product/view_model/auth_view_model.dart';
import 'package:mobile_app_product/views/pages/login.dart';
import 'package:mobile_app_product/views/pages/home_product.dart';
import 'package:mobile_app_product/views/pages/product_add.dart';
import 'package:mobile_app_product/views/pages/product_list.dart';
import 'package:mobile_app_product/views/routes/constant.dart';

class RouteGenerator {
  static final Set<String> _protectedPaths = <String>{
    productListPath,
    productAddPath,
  };

  static GoRouter createRouter(AuthViewModel authViewModel) {
    return GoRouter(
      initialLocation: loginPath,
      refreshListenable: authViewModel,
      redirect: (context, state) {
        final bool isAuthenticated = authViewModel.isAuthenticated;
        final String location = state.matchedLocation;
        final bool goingToLogin = location == loginPath;
        final bool requiresAuth = _protectedPaths.contains(location);

        if (!isAuthenticated && requiresAuth) {
          return loginPath;
        }

        if (isAuthenticated && goingToLogin) {
          return productListPath;
        }

        return null;
      },
      routes: [
        GoRoute(
          name: homeProductPath,
          path: homeProductPath,
          builder: (context, state) => const HomeProductPage(),
        ),
        GoRoute(
          name: loginPath,
          path: loginPath,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          name: productListPath,
          path: productListPath,
          builder: (context, state) => const ProductListPage(),
        ),
        GoRoute(
          name: productAddPath,
          path: productAddPath,
          builder: (context, state) => const ProductAddPage(),
        ),
      ],
    );
  }
}
