# MyMinerals

MyMinerals je mobilná aplikácia vytvorená vo Flutteri ako semestrálny projekt na predmet Vývoj aplikácií pre iOS. Aplikácia slúži na evidenciu a správu vlastnej zbierky minerálov.

## Funkcionalita

- Pridávanie, upravovanie a odstraňovanie minerálnych vzoriek.
- Evidencia základných informácií a mineralogických vlastností.
- Pridávanie fotografií z galérie alebo fotoaparátu.
- Automatické prideľovanie evidenčných čísel.
- Označovanie obľúbených vzoriek.
- Vyhľadávanie, filtrovanie a zoradenie zbierky.
- Automatické formátovanie chemických vzorcov.
- Lokálne ukladanie údajov.

## Použité technológie

- Flutter a Dart
- Riverpod – správa stavu aplikácie
- SQLite (sqflite) – lokálna databáza
- Image Picker – výber a vytváranie fotografií
- Path Provider – prístup k lokálnemu úložisku

## Štruktúra projektu

```
lib/
├── data/
│   └── dummy_specimens.dart
├── models/
│   ├── crystal_system.dart
│   ├── mineral_class.dart
│   ├── mineral_specimen.dart
│   ├── specimen_filters.dart
│   └── specimen_sort.dart
├── providers/
│   └── specimens_provider.dart
├── screens/
│   ├── collection.dart
│   ├── favorites.dart
│   ├── filters.dart
│   ├── specimen_detail.dart
│   ├── specimen_form.dart
│   └── tabs.dart
├── services/
│   ├── image_service.dart
│   └── specimen_database.dart
├── theme/
│   └── app_theme.dart
├── widgets/
│   ├── empty_state.dart
│   ├── image_input.dart
│   ├── search_input.dart
│   ├── specimen_card.dart
│   ├── specimen_image.dart
│   └── specimens_grid.dart
└── main.dart
```

- `data/` – ukážkové údaje používané počas vývoja.
- `models/` – dátové modely a enumy.
- `providers/` – správa stavu aplikácie pomocou Riverpodu.
- `screens/` – jednotlivé obrazovky aplikácie.
- `services/` – práca s databázou a ukladaním fotografií.
- `theme/` – nastavenie farieb a vzhľadu aplikácie.
- `widgets/` – opakovane použiteľné komponenty používateľského rozhrania.
- `main.dart` – vstupný bod aplikácie.

Grafické súbory sú uložené v priečinku `assets/images/`.
