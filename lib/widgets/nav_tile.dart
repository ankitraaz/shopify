import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopify/provider/nav_provider.dart';

class NavTile extends StatelessWidget {
  final String label;
  final String selected;
  final Widget page;

  const NavTile({
    Key? key,
    required this.label,
    required this.selected,
    required this.page,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 40),
      child: ListTile(
        title: Text(label),
        selected: selected == label,
        onTap: () {
          Provider.of<NavigationProvider>(
            context,
            listen: false,
          ).setSelectedPage(label);

          Navigator.pop(context); // Close drawer
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }
}
