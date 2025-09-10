import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/theme_provider.dart';
import '../provider/auth_provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Drawer(
      child: Column(
        children: [
          // ✅ Drawer Header with Logo
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.green),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Image.asset("assets/images/shopify.png", height: 40),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Admin Panel",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),

          // ✅ Drawer Items
          Expanded(
            child: ListView(
              children: [
                buildTile(Icons.home, "Home", onTap: () {}),
                buildExpandableTile(Icons.shopping_cart, "Orders", [
                  "All Orders",
                  "Drafts",
                ]),
                buildExpandableTile(Icons.shopping_bag, "Products", [
                  "All Products",
                  "Inventory",
                ]),
                buildExpandableTile(Icons.people, "Customers", [
                  "All Customers",
                  "Segments",
                ]),
                buildExpandableTile(Icons.campaign, "Marketing", [
                  "Campaigns",
                  "Automation",
                ]),
                buildExpandableTile(Icons.local_offer, "Discount", [
                  "All Discounts",
                ]),
                buildExpandableTile(Icons.article, "Content", [
                  "Blog Posts",
                  "Pages",
                ]),
                buildExpandableTile(Icons.bar_chart, "Analytics", [
                  "Reports",
                  "Dashboards",
                ]),
                buildExpandableTile(Icons.store, "Online Store", [
                  "Themes",
                  "Domains",
                ]),
                buildTile(Icons.settings, "Settings", onTap: () {}),

                // ✅ Dark Mode Toggle
                buildTile(
                  themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
                  "Toggle Dark Mode",
                  onTap: () => themeProvider.toggleTheme(),
                ),

                // ✅ Logout
                buildTile(
                  Icons.logout,
                  "Logout",
                  onTap: () async {
                    await auth.signOut();
                    Navigator.of(context).pushReplacementNamed("/login");
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Simple Tile
  Widget buildTile(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(leading: Icon(icon), title: Text(title), onTap: onTap);
  }

  // 🔹 Expandable Menu
  Widget buildExpandableTile(
    IconData icon,
    String title,
    List<String> subItems,
  ) {
    return ExpansionTile(
      leading: Icon(icon),
      title: Text(title),
      children: subItems
          .map((sub) => ListTile(title: Text(sub), onTap: () {}))
          .toList(),
    );
  }
}
