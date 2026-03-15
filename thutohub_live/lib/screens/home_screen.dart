import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../utils/permissions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.school_rounded,
                size: 140,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 40),
              Text(
                appName,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'Real-time AI tutor that sees your homework\nGrades 1–12 • CAPS aligned',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow_rounded, size: 32),
                label: const Text('Start Tutoring Session'),
                onPressed: () async {
                  if (await requestCameraAndMicPermissions(context)) {
                    Navigator.pushNamed(context, '/subject-selection');
                  }
                },
              ),
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  // TODO: Teacher dashboard, settings, progress view, etc.
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Teacher features coming soon')),
                  );
                },
                child: const Text(
                  'Teacher Dashboard / Settings',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}