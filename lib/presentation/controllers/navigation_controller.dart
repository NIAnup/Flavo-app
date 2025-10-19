import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationController extends GetxController {
  // Current selected index
  final RxInt _currentIndex = 0.obs;

  // Navigation items
  final List<NavigationItem> _navigationItems = [
    NavigationItem(
      icon: Icons.map_outlined,
      activeIcon: Icons.map,
      label: 'Map Home',
      route: '/map-home',
    ),
    NavigationItem(
      icon: Icons.book_outlined,
      activeIcon: Icons.book,
      label: 'Book',
      route: '/book',
    ),
    NavigationItem(
      icon: Icons.account_balance_wallet_outlined,
      activeIcon: Icons.account_balance_wallet,
      label: 'Earnings',
      route: '/earnings',
    ),
    NavigationItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'Settings',
      route: '/settings',
    ),
  ];

  // Getters
  int get currentIndex => _currentIndex.value;
  List<NavigationItem> get navigationItems => _navigationItems;

  @override
  void onInit() {
    super.onInit();
    // Initialize with map home as default
    _currentIndex.value = 0;
  }

  // Navigation methods
  void changeIndex(int index) {
    if (index >= 0 && index < _navigationItems.length) {
      _currentIndex.value = index;
      _navigateToRoute(_navigationItems[index].route);
    }
  }

  void _navigateToRoute(String route) {
    switch (route) {
      case '/map-home':
        // Already on map home, no navigation needed
        Get.toNamed('/map-home');
        break;
      case '/book':
        Get.toNamed('/book');
        break;
      case '/earnings':
        Get.toNamed('/earnings');
        break;
      case '/settings':
        Get.toNamed('/settings');
        break;
    }
  }

  // Check if current page is active
  bool isActive(int index) {
    return _currentIndex.value == index;
  }

  // Get current navigation item
  NavigationItem get currentItem {
    return _navigationItems[_currentIndex.value];
  }

  // Set current index without navigation (for page initialization)
  void setCurrentIndex(int index) {
    if (index >= 0 && index < _navigationItems.length) {
      _currentIndex.value = index;
    }
  }
}

class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;

  NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
  });
}
