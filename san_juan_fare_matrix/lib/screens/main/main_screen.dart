import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../config/theme.dart';

class MainScreen extends StatefulWidget {
  final Widget child;

  const MainScreen({super.key, required this.child});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _navigationItems = [
    {
      'icon': Icons.home_outlined,
      'selectedIcon': Icons.home,
      'label': 'Home',
      'route': '/main/home',
    },
    {
      'icon': Icons.search_outlined,
      'selectedIcon': Icons.search,
      'label': 'Search',
      'route': '/main/search',
    },
    {
      'icon': Icons.person_outlined,
      'selectedIcon': Icons.person,
      'label': 'Profile',
      'route': '/main/profile',
    },
    {
      'icon': Icons.settings_outlined,
      'selectedIcon': Icons.settings,
      'label': 'Settings',
      'route': '/main/settings',
    },
  ];

  void _onItemTapped(int index) {
    if (index != _selectedIndex) {
      setState(() {
        _selectedIndex = index;
      });
      context.go(_navigationItems[index]['route']);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Set system UI overlay style for main app screens
    SystemChrome.setSystemUIOverlayStyle(AppTheme.mainAppSystemUiStyle);

    // Update selected index based on current route
    final currentRoute = GoRouterState.of(context).matchedLocation;
    for (int i = 0; i < _navigationItems.length; i++) {
      if (currentRoute == _navigationItems[i]['route']) {
        if (_selectedIndex != i) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {
                _selectedIndex = i;
              });
            }
          });
        }
        break;
      }
    }

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.surfaceColor,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.textSecondaryColor,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: _navigationItems.map((item) {
            final isSelected = _navigationItems.indexOf(item) == _selectedIndex;
            return BottomNavigationBarItem(
              icon: Icon(
                isSelected ? item['selectedIcon'] : item['icon'],
                size: 24,
              ),
              label: item['label'],
            );
          }).toList(),
        ),
      ),
    );
  }
}
