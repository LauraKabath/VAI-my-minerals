import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:io';

import '../models/mineral_specimen.dart';
import '../models/mineral_class.dart';
import '../models/crystal_system.dart';
import '../providers/specimens_provider.dart';
import '../widgets/image_input.dart';

class SpecimenFormScreen extends ConsumerStatefulWidget {
  const SpecimenFormScreen({super.key, this.specimen});

  final MineralSpecimen? specimen;

  @override
  ConsumerState<SpecimenFormScreen> createState() => _SpecimenFormScreenState();
}

class _SpecimenFormScreenState extends ConsumerState<SpecimenFormScreen> {
  final _formKey = GlobalKey<FormState>();
  File? _selectedImage;

  late final TextEditingController _nameController;
  late final TextEditingController _speciesController;
  late final TextEditingController _varietyController;
  late final TextEditingController _formulaController;
  late final TextEditingController _hardnessController;
  late final TextEditingController _colorController;
  late final TextEditingController _countryController;

  MineralClass _mineralClass = MineralClass.unknown;
  CrystalSystem? _crystalSystem;

  bool get _isEditing => widget.specimen != null;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    final specimen = widget.specimen;
    _selectedImage = specimen?.image;
    _nameController = TextEditingController(text: specimen?.name);
    _speciesController = TextEditingController(text: specimen?.species);
    _varietyController = TextEditingController(text: specimen?.variety);
    _formulaController = TextEditingController(text: specimen?.formula);
    _hardnessController = TextEditingController(text: specimen?.hardness);
    _colorController = TextEditingController(text: specimen?.color);
    _countryController = TextEditingController(text: specimen?.countryOfOrigin);

    _mineralClass = specimen?.mineralClass ?? MineralClass.unknown;
    _crystalSystem = specimen?.crystalSystem;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    _varietyController.dispose();
    _formulaController.dispose();
    _hardnessController.dispose();
    _colorController.dispose();
    _countryController.dispose();

    super.dispose();
  }

  String? _optionalText(TextEditingController controller) {
    final value = controller.text.trim();
    return value.isEmpty ? null : value;
  }

  String? _validateHardness(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final parts = value.trim().replaceAll(',', '.').split(RegExp(r'[-–]'));

    if (parts.length > 2) {
      return 'Enter a number or range (e.g. 6–6.5)';
    }

    final numbers = parts.map((part) => double.tryParse(part.trim())).toList();

    if (numbers.any(
      (number) =>
          number == null || !number.isFinite || number < 1 || number > 10,
    )) {
      return 'Hardness must be between 1 and 10';
    }

    if (numbers.length == 2 && numbers.first! > numbers.last!) {
      return 'Enter a valid hardness range';
    }

    return null;
  }

  String? _formatFormula(String? formula) {
    if (formula == null || formula.trim().isEmpty) {
      return null;
    }

    const subscripts = {
      '0': '₀',
      '1': '₁',
      '2': '₂',
      '3': '₃',
      '4': '₄',
      '5': '₅',
      '6': '₆',
      '7': '₇',
      '8': '₈',
      '9': '₉',
    };

    final normalizedFormula = formula.trim().replaceAll(
      RegExp(r'\s*[.·⋅•∙・]\s*'),
      '·',
    );

    return normalizedFormula.replaceAllMapped(RegExp(r'[0-9]+'), (match) {
      if (match.start == 0 ||
          '· '.contains(normalizedFormula[match.start - 1])) {
        return match.group(0)!;
      }

      return match
          .group(0)!
          .split('')
          .map((digit) => subscripts[digit]!)
          .join();
    });
  }

  Future<void> _saveSpecimen() async {
    if (_isSaving || !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final specimen = MineralSpecimen(
      id: widget.specimen?.id,
      name: _nameController.text.trim(),
      species: _optionalText(_speciesController),
      variety: _optionalText(_varietyController),
      mineralClass: _mineralClass,
      image: _selectedImage,
      formula: _formatFormula(_optionalText(_formulaController)),
      hardness: _optionalText(_hardnessController),
      color: _optionalText(_colorController),
      crystalSystem: _crystalSystem,
      countryOfOrigin: _optionalText(_countryController),
      isFavorite: widget.specimen?.isFavorite ?? false,
    );

    final notifier = ref.read(specimensProvider.notifier);

    try {
      if (_isEditing) {
        await notifier.updateSpecimen(specimen);
      } else {
        await notifier.addSpecimen(specimen);
      }

      if (!mounted) {
        return;
      }

      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to save specimen')));
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    String? hint,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, hintText: hint),
        validator: validator,
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit specimen' : 'Add specimen'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _sectionTitle('Specimen photo'),
              ImageInput(
                image: _selectedImage,
                enabled: !_isSaving,
                onSelectImage: (image) {
                  setState(() {
                    _selectedImage = image;
                  });
                },
              ),
              const SizedBox(height: 16),
              _sectionTitle('Basic information'),
              Text(
                'Catalog number: '
                '${widget.specimen?.catalogNumber ?? 'Assigned on save'}',
              ),
              const SizedBox(height: 16),

              _textField(
                _nameController,
                'Specimen name *',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a specimen name';
                  }
                  return null;
                },
              ),
              _textField(_speciesController, 'Mineral species'),
              _textField(_varietyController, 'Variety'),

              DropdownButtonFormField<MineralClass>(
                initialValue: _mineralClass,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Mineral class'),
                items: MineralClass.values.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item.label));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _mineralClass = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 16),
              _sectionTitle('Mineral properties'),

              _textField(
                _formulaController,
                'Chemical formula',
                hint: 'e.g. SiO2',
              ),
              _textField(
                _hardnessController,
                'Mohs hardness',
                hint: 'e.g. 7 or 6–6.5',
                validator: _validateHardness,
              ),
              _textField(_colorController, 'Color'),

              DropdownButtonFormField<CrystalSystem>(
                initialValue: _crystalSystem,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Crystal system'),
                items: [
                  const DropdownMenuItem<CrystalSystem>(
                    value: null,
                    child: Text('Not specified'),
                  ),
                  ...CrystalSystem.values.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item.label),
                    );
                  }),
                ],
                onChanged: (value) {
                  setState(() {
                    _crystalSystem = value;
                  });
                },
              ),

              const SizedBox(height: 16),
              _sectionTitle('Origin'),

              _textField(_countryController, 'Country of origin'),

              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveSpecimen,
                icon: const Icon(Icons.save_outlined),
                label: Text(_isSaving ? 'Saving...' : 'Save specimen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
