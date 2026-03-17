import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product_model.dart';
import '../../providers/product_provider.dart';

class EditProductScreen extends StatefulWidget {
  final ProductModel product;

  const EditProductScreen({
    super.key,
    required this.product,
  });

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController price;
  late TextEditingController stock;
  late TextEditingController image;
  late TextEditingController description;

  // =========================================
  // INIT
  // =========================================
  @override
  void initState() {
    super.initState();

    name = TextEditingController(text: widget.product.name);
    price = TextEditingController(text: widget.product.price.toString());
    stock = TextEditingController(text: widget.product.stock.toString());
    image = TextEditingController(text: widget.product.imageUrl);
    description =
        TextEditingController(text: widget.product.description);
  }

  // =========================================
  // SAVE UPDATE
  // =========================================
  void save() {
    if (!_formKey.currentState!.validate()) return;

    context.read<ProductProvider>().updateProduct(
          ProductModel(
            id: widget.product.id,
            name: name.text.trim(),
            price: double.parse(price.text.trim()),
            stock: int.parse(stock.text.trim()),
            imageUrl: image.text.trim(),
            description: description.text.trim(),
            createdAt: widget.product.createdAt,
          ),
        );

    Navigator.pop(context);
  }

  // =========================================
  // DISPOSE
  // =========================================
  @override
  void dispose() {
    name.dispose();
    price.dispose();
    stock.dispose();
    image.dispose();
    description.dispose();
    super.dispose();
  }

  // =========================================
  // UI
  // =========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 500,
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Update Product",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      _field(name, "Product Name"),
                      _field(price, "Price", number: true),
                      _field(stock, "Stock", number: true),
                      _field(image, "Image URL"),
                      _field(description, "Description", lines: 3),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: save,
                          child: const Text("UPDATE PRODUCT"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =========================================
  // Reusable Field
  // =========================================
  Widget _field(
    TextEditingController controller,
    String label, {
    bool number = false,
    int lines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        keyboardType:
            number ? TextInputType.number : TextInputType.text,
        validator: (v) {
          if (v == null || v.trim().isEmpty) return "Required";
          if (number && num.tryParse(v) == null) return "Invalid number";
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
