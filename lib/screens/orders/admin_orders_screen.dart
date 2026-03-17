import 'package:flutter/material.dart';
import '../../services/order_api.dart';
import '../../models/order_model.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  List<OrderModel> orders = [];

  bool loading = true;
  String? error;

  Future<void> load() async {
    try {
      setState(() {
        loading = true;
        error = null;
      });

      final data = await OrderApi.getOrders();

      if (!mounted) return;

      setState(() {
        orders = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        error = e.toString();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    load();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders Management"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: loading
            ? const Center(child: CircularProgressIndicator())
            : error != null
            ? Center(child: Text(error!))
            : orders.isEmpty
            ? const Center(child: Text("No Orders Found"))
            : RefreshIndicator(
                onRefresh: load,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),

                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 28,
                    headingRowColor: WidgetStatePropertyAll(
                      Colors.grey.shade200,
                    ),

                    columns: const [
                      DataColumn(label: Text("Customer")),
                      DataColumn(label: Text("Mobile")),
                      DataColumn(label: Text("Address")),
                      DataColumn(label: Text("Amount")),
                      DataColumn(label: Text("Status")),
                      DataColumn(label: Text("Action")),
                    ],

                    rows: orders.map((o) {
                      return DataRow(
                        cells: [
                          DataCell(Text(o.customerName)),

                          DataCell(Text(o.mobile)),

                          DataCell(
                            SizedBox(
                              width: 200,
                              child: Text(
                                o.address,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),

                          DataCell(
                            Text(
                              "₹ ${o.totalAmount}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),

                          DataCell(
                            DropdownButton<String>(
                              value: o.status,
                              underline: const SizedBox(),

                              items: const [
                                DropdownMenuItem(
                                  value: "pending",
                                  child: Text("Pending"),
                                ),
                                DropdownMenuItem(
                                  value: "shipped",
                                  child: Text("Shipped"),
                                ),
                                DropdownMenuItem(
                                  value: "delivered",
                                  child: Text("Delivered"),
                                ),
                              ],

                              onChanged: (v) async {
                                await OrderApi.updateStatus(o.id, v!);
                                load();
                              },
                            ),
                          ),

                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.refresh),
                              onPressed: load,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
      ),
    );
  }
}
