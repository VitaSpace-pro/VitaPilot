import 'package:flutter/material.dart';
import 'package:life_system/domain/models/dimension.dart';

class NavigationViewModel extends ChangeNotifier {
  Dimension _currentDimension = const Dimension(id: 1, name: 'Mental', description: 'Mindset');
  int _currentBottomNavIndex = 1; // Default to 1 (Teachings) on startup

  Dimension get currentDimension => _currentDimension;
  int get currentBottomNavIndex => _currentBottomNavIndex;

  void selectDimension(Dimension dimension) {
    if (_currentDimension.id != dimension.id) {
      _currentDimension = dimension;
      _currentBottomNavIndex = 0; // Reset tab when switching dimensions
      notifyListeners();
    }
  }

  void selectBottomNavIndex(int index) {
    if (_currentBottomNavIndex != index) {
      _currentBottomNavIndex = index;
      notifyListeners();
    }
  }
}
