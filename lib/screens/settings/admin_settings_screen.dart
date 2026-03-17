import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/theme_provider.dart';
import '../../routes/route_names.dart';
import '../../services/admin_auth_service.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final dark = theme.isDark;

    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacementNamed(context, RouteNames.dashboard);
        return false;
      },

      child: Scaffold(
        appBar: AppBar(
          title: const Text("Settings"),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushReplacementNamed(context, RouteNames.dashboard);
            },
          ),
        ),

        body: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 600,
              child: Column(
                children: [
                  _card(
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          child: Icon(Icons.admin_panel_settings, size: 30),
                        ),
                        const SizedBox(width: 16),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Admin",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("admin@email.com"),
                            ],
                          ),
                        ),

                        TextButton(onPressed: () {}, child: const Text("Edit")),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  _card(
                    child: ListTile(
                      leading: const Icon(Icons.settings_applications),
                      title: const Text("App Configuration"),
                      subtitle: const Text("Store, tax, delivery settings"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.appConfig);
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  _card(
                    child: SwitchListTile(
                      value: dark,
                      title: const Text("Dark Mode"),
                      subtitle: const Text("Enable dark theme"),
                      secondary: const Icon(Icons.dark_mode),
                      onChanged: (_) => context.read<ThemeProvider>().toggle(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  _card(
                    child: ListTile(
                      leading: const Icon(Icons.lock),
                      title: const Text("Change Password"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  _card(
                    child: const ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text("App Version"),
                      trailing: Text("1.0.0"),
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text("Logout"),
                      onPressed: () async {
                        await AdminAuthService.logout();

                        if (!context.mounted) return;

                        Navigator.pushReplacementNamed(
                          context,
                          RouteNames.login,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}
