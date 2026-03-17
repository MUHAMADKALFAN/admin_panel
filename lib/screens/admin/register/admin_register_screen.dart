import 'package:flutter/material.dart';
import '../../../routes/route_names.dart';
import '../../../services/admin_auth_service.dart';

class AdminRegisterScreen extends StatefulWidget {
  const AdminRegisterScreen({super.key});

  @override
  State<AdminRegisterScreen> createState() => _AdminRegisterScreenState();
}

class _AdminRegisterScreenState extends State<AdminRegisterScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool loading = false;
  String? error;

  // =====================================
  // REGISTER
  // =====================================
  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      loading = true;
      error = null;
    });

    final ok = await AdminAuthService.register(
      name.text.trim(),
      email.text.trim(),
      password.text.trim(),
    );

    if (!mounted) return;

    setState(() => loading = false);

    if (ok) {
      Navigator.pushReplacementNamed(context, RouteNames.login);
    } else {
      setState(() => error = "Registration failed");
    }
  }

  // =====================================
  // UI
  // =====================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 14,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: SizedBox(
                width: 420,
                child: Padding(
                  padding: const EdgeInsets.all(32),

                  child: Form(
                    key: _formKey,

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        // ================= ICON
                        const CircleAvatar(
                          radius: 34,
                          backgroundColor: Color(0xFF1565C0),
                          child: Icon(
                            Icons.person_add,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // ================= TITLE
                        const Text(
                          "Create Admin Account",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black, // ✅ BLACK
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          "Register to manage your store",
                          style: TextStyle(
                            color: Colors.black87, // ✅ BLACK SHADE
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // ================= FIELDS
                        _field(name, "Name", Icons.person),
                        const SizedBox(height: 16),

                        _field(email, "Email", Icons.email),
                        const SizedBox(height: 16),

                        _field(password, "Password", Icons.lock,
                            obscure: true),

                        // ================= ERROR
                        if (error != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            error!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],

                        const SizedBox(height: 26),

                        // ================= BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 50,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1565C0),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),

                            onPressed: loading ? null : register,

                            child: loading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "REGISTER",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      letterSpacing: 1,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // ================= LOGIN LINK
                        TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(
                            context,
                            RouteNames.login,
                          ),
                          child: const Text(
                            "Already have account? Login",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // ✅ BLACK
                            ),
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
      ),
    );
  }

  // =====================================
  // FIELD
  // =====================================
  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool obscure = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,

      validator: (v) =>
          v == null || v.isEmpty ? "$label required" : null,

      style: const TextStyle(
        color: Colors.black,          // ✅ BLACK
        fontWeight: FontWeight.w600,  // ✅ BOLD
        fontSize: 15,
      ),

      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w600,
        ),
        prefixIcon: Icon(icon, color: Colors.blue),
        filled: true,
        fillColor: Colors.grey.shade100,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
