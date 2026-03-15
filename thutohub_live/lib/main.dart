import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'core/app_providers.dart';
import 'screens/home_screen.dart';
import 'screens/live_tutor_screen.dart';
import 'screens/subject_selection_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ThutoHub Live Tutor',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/subject-selection': (context) => const SubjectSelectionScreen(),
        '/live-tutor': (context) => const LiveTutorScreen(),
      },
    );
  }
}