import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../routes/route_names.dart';
import '../../services/admin_auth_service.dart';
import '../../providers/product_provider.dart';
import '../../services/order_api.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int productsCount = 0;
  int ordersCount = 0;

  @override
  void initState() {
    super.initState();

    Future.microtask(_loadCounts);
  }

  Future<void> _loadCounts() async {
    final provider = context.read<ProductProvider>();
    await provider.loadProducts();

    final orders = await OrderApi.getOrders();

    if (!mounted) return;

    setState(() {
      productsCount = provider.products.length;
      ordersCount = orders.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = ModalRoute.of(context)?.settings.name;

    return Scaffold(
      body: Row(
        children: [

          Container(
            width: 250,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF1E88E5)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),

            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 24),

                  const Icon(
                    Icons.admin_panel_settings,
                    color: Colors.white,
                    size: 55,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "ADMIN PANEL",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 35),

                  _sideItem(context, current, Icons.dashboard, "Dashboard",
                      RouteNames.dashboard),

                  _sideItem(context, current, Icons.inventory, "Products",
                      RouteNames.products),

                  _sideItem(context, current, Icons.add_box, "Add Product",
                      RouteNames.addProduct),

                  _sideItem(context, current, Icons.shopping_cart, "Orders",
                      RouteNames.orders),

                  _sideItem(context, current, Icons.settings, "Settings",
                      RouteNames.settings),

                  const Spacer(),

                  _sideItem(context, current, Icons.logout, "Logout", "logout"),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.grey.shade100,
              padding: const EdgeInsets.all(28),

              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Dashboard Overview",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // =================================================
                    // STATS CARDS
                    // =================================================
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        _statCard("Products", productsCount,
                            Icons.inventory, Colors.green),

                        _statCard("Orders", ordersCount,
                            Icons.shopping_cart, Colors.purple),

                        _statCard("Sales", 0,
                            Icons.currency_rupee, Colors.orange),
                      ],
                    ),

                    const SizedBox(height: 35),

                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        _actionCard(context, "Manage Products",
                            Icons.inventory, RouteNames.products),

                        _actionCard(context, "Add Product",
                            Icons.add_box, RouteNames.addProduct),

                        _actionCard(context, "Orders",
                            Icons.shopping_cart, RouteNames.orders),

                        _actionCard(context, "App Config",
                            Icons.settings_applications, RouteNames.appConfig),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sideItem(
      BuildContext context,
      String? current,
      IconData icon,
      String title,
      String route,
      ) {
    final active = current == route;

    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      tileColor: active ? Colors.white.withOpacity(.15) : null,

      hoverColor: Colors.white.withOpacity(.08),

      onTap: () async {
        if (route == "logout") {
          await AdminAuthService.logout();
          if (!context.mounted) return;
          Navigator.pushReplacementNamed(context, RouteNames.login);
        } else {
          if (current != route) {
            Navigator.pushReplacementNamed(context, route);
          }
        }
      },
    );
  }

  Widget _statCard(
      String title, int count, IconData icon, Color color) {
    return SizedBox(
      width: 270,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withOpacity(.15),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$count",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(title),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionCard(
      BuildContext context,
      String title,
      IconData icon,
      String route,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.pushReplacementNamed(context, route),

      child: Card(
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),

        child: SizedBox(
          width: 230,
          height: 140,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 34, color: Colors.blue),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
