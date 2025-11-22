import 'package:flutter/material.dart';
import '../models/page_model.dart';

class SidebarViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  final List<PageModel> pages = const [
    PageModel(title: "Home", icon: "H"),
    PageModel(title: "About", icon: "A"),
    PageModel(title: "Projects", icon: "P"),
    PageModel(title: "Skills", icon: "S"),
    PageModel(title: "Contact", icon: "C"),

  ];

  void selectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
