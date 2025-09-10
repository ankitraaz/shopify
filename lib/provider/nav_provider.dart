import 'package:flutter/material.dart';

class NavigationProvider with ChangeNotifier {
  String _selectedPage = 'Home';

  String get selectedPage => _selectedPage;

  void setSelectedPage(String page) {
    _selectedPage = page;
    notifyListeners();
  }
}
