import 'package:flutter/material.dart';

import '../models/mineral_class.dart';
import '../models/crystal_system.dart';
import '../models/specimen_filters.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({
    super.key,
    required this.filters,
    required this.countries,
  });

  final SpecimenFilters filters;
  final List<String> countries;

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  MineralClass? _mineralClass;
  CrystalSystem? _crystalSystem;
  String? _countryOfOrigin;

  int _resetVersion = 0;

  @override
  void initState() {
    super.initState();

    _mineralClass = widget.filters.mineralClass;
    _crystalSystem = widget.filters.crystalSystem;

    _countryOfOrigin = widget.countries.contains(widget.filters.countryOfOrigin)
        ? widget.filters.countryOfOrigin
        : null;
  }

  void _resetFilters() {
    setState(() {
      _mineralClass = null;
      _crystalSystem = null;
      _countryOfOrigin = null;
      _resetVersion++;
    });
  }

  void _applyFilters() {
    Navigator.of(context).pop(
      SpecimenFilters(
        mineralClass: _mineralClass,
        crystalSystem: _crystalSystem,
        countryOfOrigin: _countryOfOrigin,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters'),
        actions: [
          TextButton(onPressed: _resetFilters, child: const Text('Reset')),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<MineralClass>(
              key: ValueKey('class-$_resetVersion'),
              initialValue: _mineralClass,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Mineral class'),
              items: [
                const DropdownMenuItem<MineralClass>(
                  value: null,
                  child: Text('All classes'),
                ),
                ...MineralClass.values.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item.label));
                }),
              ],
              onChanged: (value) {
                setState(() {
                  _mineralClass = value;
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<CrystalSystem>(
              key: ValueKey('system-$_resetVersion'),
              initialValue: _crystalSystem,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Crystal system'),
              items: [
                const DropdownMenuItem<CrystalSystem>(
                  value: null,
                  child: Text('All crystal systems'),
                ),
                ...CrystalSystem.values.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item.label));
                }),
              ],
              onChanged: (value) {
                setState(() {
                  _crystalSystem = value;
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              key: ValueKey('country-$_resetVersion'),
              initialValue: _countryOfOrigin,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Country of origin'),
              items: [
                const DropdownMenuItem<String>(
                  value: null,
                  child: Text('All countries'),
                ),
                ...widget.countries.map((country) {
                  return DropdownMenuItem(
                    value: country,
                    child: Text(country, overflow: TextOverflow.ellipsis),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() {
                  _countryOfOrigin = value;
                });
              },
            ),

            const SizedBox(height: 32),

            ElevatedButton.icon(
              onPressed: _applyFilters,
              icon: const Icon(Icons.check),
              label: const Text('Apply filters'),
            ),
          ],
        ),
      ),
    );
  }
}
