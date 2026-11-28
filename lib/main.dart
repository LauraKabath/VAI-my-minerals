import 'package:flutter/material.dart';

import 'screens/tabs.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyMineralsApp());
}

class MyMineralsApp extends StatelessWidget {
  const MyMineralsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyMinerals',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const TabsScreen(),
    );
  }
}
