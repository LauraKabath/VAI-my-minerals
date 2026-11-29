import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/mineral_specimen.dart';
import '../models/specimen_filters.dart';
import '../models/specimen_sort.dart';
import '../providers/specimens_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/search_input.dart';
import '../widgets/specimens_grid.dart';
import 'filters.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _searchController = TextEditingController();

  String _searchQuery = '';

  SpecimenFilters _filters = const SpecimenFilters();

  SpecimenSort _sort = SpecimenSort.newest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> _getCountries(List<MineralSpecimen> specimens) {
    final countries = <String, String>{};

    for (final specimen in specimens) {
      final country = specimen.countryOfOrigin?.trim();

      if (country != null && country.isNotEmpty) {
        countries.putIfAbsent(country.toLowerCase(), () => country);
      }
    }

    return countries.values.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }

  Future<void> _openFilters(List<MineralSpecimen> specimens) async {
    FocusScope.of(context).unfocus();

    final result = await Navigator.of(context).push<SpecimenFilters>(
      MaterialPageRoute(
        builder: (context) => FiltersScreen(
          filters: _filters,
          countries: _getCountries(specimens),
        ),
      ),
    );

    if (result == null || !mounted) {
      return;
    }

    setState(() {
      _filters = result;
    });
  }

  bool _matchesSearch(MineralSpecimen specimen) {
    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return true;
    }

    final searchableValues = [
      specimen.name,
      specimen.catalogNumber,
      specimen.species,
      specimen.variety,
    ];

    return searchableValues.any(
      (value) => value?.toLowerCase().contains(query) ?? false,
    );
  }

  bool _matchesFilters(MineralSpecimen specimen) {
    if (_filters.mineralClass != null &&
        specimen.mineralClass != _filters.mineralClass) {
      return false;
    }

    if (_filters.crystalSystem != null &&
        specimen.crystalSystem != _filters.crystalSystem) {
      return false;
    }

    if (_filters.countryOfOrigin != null &&
        specimen.countryOfOrigin?.trim().toLowerCase() !=
            _filters.countryOfOrigin?.toLowerCase()) {
      return false;
    }

    return true;
  }

  List<MineralSpecimen> _getVisibleSpecimens(List<MineralSpecimen> specimens) {
    final result = specimens.where((specimen) {
      return _matchesSearch(specimen) && _matchesFilters(specimen);
    }).toList();

    switch (_sort) {
      case SpecimenSort.newest:
        result.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
        break;

      case SpecimenSort.oldest:
        result.sort((a, b) => (a.id ?? 0).compareTo(b.id ?? 0));
        break;

      case SpecimenSort.nameAscending:
        result.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
        break;

      case SpecimenSort.nameDescending:
        result.sort(
          (a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()),
        );
        break;
    }

    return result;
  }

  void _clearSearchAndFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _filters = const SpecimenFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    final specimens = ref.watch(specimensProvider);

    final colorScheme = Theme.of(context).colorScheme;

    if (specimens.isEmpty) {
      return const EmptyState(
        icon: Icons.diamond_outlined,
        title: 'Your collection is empty',
        message: 'Add your first mineral specimen to start your collection.',
      );
    }

    final visibleSpecimens = _getVisibleSpecimens(specimens);

    final hasActiveSearch =
        _searchQuery.trim().isNotEmpty || _filters.hasActiveFilters;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: SearchInput(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Filters',
                    style: IconButton.styleFrom(
                      backgroundColor: _filters.hasActiveFilters
                          ? colorScheme.secondaryContainer
                          : colorScheme.surface,
                    ),
                    icon: Badge(
                      isLabelVisible: _filters.hasActiveFilters,
                      label: Text('${_filters.activeCount}'),
                      child: const Icon(Icons.tune),
                    ),
                    onPressed: () {
                      _openFilters(specimens);
                    },
                  ),
                  PopupMenuButton<SpecimenSort>(
                    tooltip: 'Sort specimens',
                    icon: const Icon(Icons.sort),
                    initialValue: _sort,
                    onSelected: (value) {
                      setState(() {
                        _sort = value;
                      });
                    },
                    itemBuilder: (context) {
                      return SpecimenSort.values.map((item) {
                        return PopupMenuItem(
                          value: item,
                          child: Text(item.label),
                        );
                      }).toList();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      hasActiveSearch
                          ? '${visibleSpecimens.length} of '
                                '${specimens.length} specimens'
                          : '${specimens.length} '
                                '${specimens.length == 1 ? 'specimen' : 'specimens'}',
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  ),
                  if (hasActiveSearch)
                    TextButton(
                      onPressed: _clearSearchAndFilters,
                      child: const Text('Clear'),
                    ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: visibleSpecimens.isEmpty
              ? const EmptyState(
                  icon: Icons.search_off,
                  title: 'No specimens found',
                  message: 'Try a different search or change your filters.',
                )
              : SpecimensGrid(specimens: visibleSpecimens),
        ),
      ],
    );
  }
}
