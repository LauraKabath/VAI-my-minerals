import 'package:flutter/material.dart';
import 'package:my_minerals/screens/specimen_form.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/specimens_provider.dart';
import '../theme/app_theme.dart';
import 'collection.dart';
import 'favorites.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;
  late Future<void> _specimensFuture;

  @override
  void initState() {
    super.initState();

    // Načítanie zbierky pri spustení aplikácie
    _specimensFuture = ref.read(specimensProvider.notifier).loadSpecimens();
  }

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
      body: SafeArea(
        child: FutureBuilder(
          future: _specimensFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Unable to load collection'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _specimensFuture = ref
                              .read(specimensProvider.notifier)
                              .loadSpecimens();
                        });
                      },
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              );
            }

            return activePage;
          },
        ),
      ),
      floatingActionButton: FutureBuilder(
        future: _specimensFuture,
        builder: (context, snapshot) {
          if (_selectedPageIndex != 0 ||
              snapshot.connectionState != ConnectionState.done ||
              snapshot.hasError) {
            return const SizedBox.shrink();
          }

          return FloatingActionButton(
            tooltip: 'Add specimen',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SpecimenFormScreen(),
                ),
              );
            },
            child: const Icon(Icons.add),
          );
        },
      ),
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
