import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../core/app_providers.dart';
import '../utils/permissions.dart';
import 'live_tutor_screen.dart';

class SubjectSelectionScreen extends StatefulWidget {
  const SubjectSelectionScreen({super.key});

  @override
  State<SubjectSelectionScreen> createState() => _SubjectSelectionScreenState();
}

class _SubjectSelectionScreenState extends State<SubjectSelectionScreen> {
  String? _selectedGrade;
  String? _selectedSubject;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Grade & Subject'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Text(
                'What are you working on today?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Select your current grade and subject',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              DropdownButtonFormField<String>(
                value: _selectedGrade,
                hint: const Text('Select Grade'),
                decoration: const InputDecoration(
                  labelText: 'Grade',
                  border: OutlineInputBorder(),
                ),
                items: grades.map((grade) {
                  return DropdownMenuItem(
                    value: grade,
                    child: Text(grade),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedGrade = value);
                  appState.setGrade(value);
                },
              ),
              const SizedBox(height: 32),

              DropdownButtonFormField<String>(
                value: _selectedSubject,
                hint: const Text('Select Subject'),
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
                items: commonSubjects.map((subject) {
                  return DropdownMenuItem(
                    value: subject,
                    child: Text(subject),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedSubject = value);
                  appState.setSubject(value);
                },
              ),
              const SizedBox(height: 64),

              ElevatedButton.icon(
                icon: const Icon(Icons.mic_rounded),
                label: const Text('Start Live Tutor Session'),
                onPressed: appState.canStartTutor
                    ? () async {
                        // Double-check permissions before going live
                        if (await requestCameraAndMicPermissions(context)) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LiveTutorScreen(),
                            ),
                          );
                        }
                      }
                    : null,
              ),
              const SizedBox(height: 24),
              const Text(
                'You will need camera access to show homework and microphone to speak',
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}