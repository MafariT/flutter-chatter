import 'package:chatter/services/auth/auth_service.dart';
import 'package:chatter/pages/settings_page.dart';
import 'package:flutter/material.dart';

class PrimaryDrawer extends StatelessWidget {
  const PrimaryDrawer({super.key});

  void logout() {
    final auth = AuthService();
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.message,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: ListTile(
                  title: const Text("HOME"),
                  leading: const Icon(Icons.home_outlined),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: ListTile(
                  title: const Text("SETTINGS"),
                  leading: const Icon(Icons.settings_outlined),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 24),
            child: ListTile(
              title: const Text("LOGOUT"),
              leading: const Icon(Icons.logout_outlined),
              onTap: logout,
            ),
          ),
        ],
      ),
    );
  }
}
