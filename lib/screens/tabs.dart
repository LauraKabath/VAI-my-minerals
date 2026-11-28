import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'collection.dart';
import 'favorites.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activePage = const CollectionScreen();

    Widget activeTitle = const Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'My',
            style: TextStyle(
              color: AppTheme.oliveGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: 'Minerals',
            style: TextStyle(
              color: AppTheme.darkEarth,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );

    if (_selectedPageIndex == 1) {
      activePage = const FavoritesScreen();
      activeTitle = const Text('Favorites');
    }

    return Scaffold(
      appBar: AppBar(title: activeTitle),

      body: SafeArea(child: activePage),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedPageIndex,
        onDestinationSelected: _selectPage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Collection',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
