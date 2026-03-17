import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/product_provider.dart';
import 'providers/theme_provider.dart';
import 'routes/app_routes.dart';
import 'routes/route_names.dart';
import 'services/admin_auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final loggedIn = await AdminAuthService.isLoggedIn();

  runApp(
    AdminApp(
      startRoute:
          loggedIn ? RouteNames.dashboard : RouteNames.login,
    ),
  );
}

class AdminApp extends StatelessWidget {
  final String startRoute;

  const AdminApp({super.key, required this.startRoute});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: _AppView(startRoute: startRoute),
    );
  }
}

class _AppView extends StatelessWidget {
  final String startRoute;

  const _AppView({required this.startRoute});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Admin Panel",

      themeMode: theme.mode,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),

      onGenerateRoute: AppRoutes.generateRoute,

      initialRoute: startRoute,
    );
  }
}