import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/product_provider.dart';
import '../../routes/route_names.dart';

class AdminProductsScreen extends StatefulWidget {
  const AdminProductsScreen({super.key});

  @override
  State<AdminProductsScreen> createState() => _AdminProductsScreenState();
}

class _AdminProductsScreenState extends State<AdminProductsScreen> {
  // ====================================
  // INIT
  // ====================================
  @override
  void initState() {
    super.initState();

    final provider = context.read<ProductProvider>();

    /// first load
    provider.init();

    /// 🔥 auto refresh every 5 seconds
    provider.startAutoRefresh(seconds: 5);
  }

  // ====================================
  // CLEANUP (IMPORTANT)
  // ====================================
  @override
  void dispose() {
    context.read<ProductProvider>().stopAutoRefresh();
    super.dispose();
  }

  // ====================================
  // UI
  // ====================================
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, RouteNames.addProduct),
            icon: const Icon(Icons.add),
            label: const Text("Add"),
          ),
          const SizedBox(width: 12),
        ],
      ),

      // ====================================
      // BODY
      // ====================================
      body: RefreshIndicator(
        onRefresh: provider.refresh, // 🔥 pull refresh
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: provider.loading
              ? const Center(child: CircularProgressIndicator())
              : Card(
                  child: provider.products.isEmpty
                      ? const Center(child: Text("No Products Found"))
                      : SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            columns: const [
                              DataColumn(label: Text("Name")),
                              DataColumn(label: Text("Price")),
                              DataColumn(label: Text("Stock")),
                              DataColumn(label: Text("Actions")),
                            ],
                            rows: provider.products.map((p) {
                              return DataRow(
                                cells: [
                                  DataCell(Text(p.name)),
                                  DataCell(Text("₹${p.price}")),
                                  DataCell(Text("${p.stock}")),
                                  DataCell(
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit),
                                          onPressed: () => Navigator.pushNamed(
                                            context,
                                            RouteNames.editProduct,
                                            arguments: p,
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                          onPressed: () async {
                                            await provider.deleteProduct(p.id);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                ),
        ),
      ),
    );
  }
}
