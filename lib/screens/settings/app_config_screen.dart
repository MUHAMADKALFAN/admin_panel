import 'package:flutter/material.dart';

class AppConfigScreen extends StatefulWidget {
  const AppConfigScreen({super.key});

  @override
  State<AppConfigScreen> createState() => _AppConfigScreenState();
}

class _AppConfigScreenState extends State<AppConfigScreen> {
  final _formKey = GlobalKey<FormState>();

  final appName = TextEditingController(text: "My Store");
  final currency = TextEditingController(text: "₹");
  final tax = TextEditingController(text: "5");
  final delivery = TextEditingController(text: "40");

  bool codEnabled = true;
  bool loading = false;

  // =====================================
  // SAVE CONFIG (API later)
  // =====================================
  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => loading = false);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Configuration Saved")));
  }

  // =====================================
  // UI
  // =====================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Configuration")),

      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 600,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _field(appName, "App Name"),
                      _field(currency, "Currency Symbol"),
                      _field(tax, "Tax (%)", number: true),
                      _field(delivery, "Delivery Charge", number: true),

                      const SizedBox(height: 10),

                      SwitchListTile(
                        value: codEnabled,
                        title: const Text("Enable Cash On Delivery"),
                        onChanged: (v) => setState(() => codEnabled = v),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: loading ? null : save,
                          child: loading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text("SAVE SETTINGS"),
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

  // =====================================
  // TEXT FIELD
  // =====================================
  Widget _field(TextEditingController c, String label, {bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        validator: (v) => v == null || v.isEmpty ? "Required" : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
