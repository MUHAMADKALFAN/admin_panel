import 'package:flutter/material.dart';

import '../screens/admin/login/admin_login_screen.dart';
import '../screens/admin/register/admin_register_screen.dart';

import '../screens/dashboard/admin_dashboard.dart';

import '../screens/products/admin_products_screen.dart';
import '../screens/products/add_product_screen.dart';
import '../screens/products/edit_product_screen.dart';

import '../screens/orders/admin_orders_screen.dart'; // ✅ ADD THIS

import '../screens/settings/admin_settings_screen.dart';
import '../screens/settings/app_config_screen.dart';

import '../models/product_model.dart';
import 'route_names.dart';

class AppRoutes {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case RouteNames.login:
        return _page(const AdminLoginScreen());

      case RouteNames.register:
        return _page(const AdminRegisterScreen());

      case RouteNames.dashboard:
        return _page(const AdminDashboard());

      case RouteNames.products:
        return _page(const AdminProductsScreen());

      case RouteNames.addProduct:
        return _page(const AddProductScreen());

      case RouteNames.editProduct:
        final product = settings.arguments as ProductModel;
        return _page(EditProductScreen(product: product));

      case RouteNames.orders:
        return _page(const AdminOrdersScreen());

      case RouteNames.settings:
        return _page(const AdminSettingsScreen());

      case RouteNames.appConfig:
        return _page(const AppConfigScreen());

      default:
        return _page(
          const Scaffold(body: Center(child: Text("Route not found"))),
        );
    }
  }

  static MaterialPageRoute _page(Widget child) =>
      MaterialPageRoute(builder: (_) => child);
}
