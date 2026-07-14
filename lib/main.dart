import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/navigation/main_scaffold.dart';
import 'theme/app_theme.dart';

void main() {
  // ProviderScope is required at the very root of the app to use Riverpod.
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Airbnb Clone',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Separated theme logic!
      home: const MainScaffold(),
    );
  }
}

