import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_product/repositories/auth/auth_repositories.dart';
import 'package:mobile_app_product/repositories/product/product_repositories.dart';
import 'package:mobile_app_product/repositories/user/user_repositories.dart';
import 'package:mobile_app_product/services/api_client.dart';
import 'package:mobile_app_product/services/remote_auth_services.dart';
import 'package:mobile_app_product/services/remote_product_services.dart';
import 'package:mobile_app_product/services/remote_user_services.dart';
import 'package:mobile_app_product/view_model/auth_view_model.dart';
import 'package:mobile_app_product/view_model/product_view_model.dart';
import 'package:mobile_app_product/view_model/user_view_model.dart';
import 'package:mobile_app_product/views/routes/route_generator.dart';
import 'package:mobile_app_product/views/themes/themes.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final apiClient = ApiClient();

  final authRepository = AuthRepository(
    remoteAuthServices: RemoteAuthServices(apiClient: apiClient),
  );
  final authViewModel = AuthViewModel(
    authRepository: authRepository,
    preferences: preferences,
  );
  final router = RouteGenerator.createRouter(authViewModel);

  runApp(
    MyApp(
      apiClient: apiClient,
      authViewModel: authViewModel,
      router: router,
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.apiClient,
    required this.authViewModel,
    required this.router,
  });

  final ApiClient apiClient;
  final AuthViewModel authViewModel;
  final GoRouter router;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthViewModel>.value(
          value: widget.authViewModel,
        ),
        ChangeNotifierProvider<ProductViewModel>(
          create: (_) => ProductViewModel(
            productRepository: ProductRepository(
              remoteProductServices:
                  RemoteProductServices(apiClient: widget.apiClient),
            ),
          ),
        ),
        ChangeNotifierProvider<UserViewModel>(
          create: (_) => UserViewModel(
            userRepository: UserRepository(
              remoteUserServices:
                  RemoteUserServices(apiClient: widget.apiClient),
            ),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        theme: ThemesConfig().lightTheme,
        darkTheme: ThemesConfig().darkTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: widget.router,
      ),
    );
  }
}
