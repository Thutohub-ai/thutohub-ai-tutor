import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';

import '../core/constants.dart';
import '../core/app_providers.dart';
import '../services/camera_service.dart';
import '../widgets/camera_preview_widget.dart';
import '../widgets/response_display.dart';

class LiveTutorScreen extends StatefulWidget {
  const LiveTutorScreen({super.key});

  @override
  State<LiveTutorScreen> createState() => _LiveTutorScreenState();
}

class _LiveTutorScreenState extends State<LiveTutorScreen> {
  final CameraService _cameraService = CameraService();
  final FlutterTts _tts = FlutterTts();

  String _aiResponse = '';
  bool _isProcessing = false;
  final TextEditingController _textController = TextEditingController();

  // YOUR CORRECT BACKEND URL (no .a.)
  static const String backendUrl = 'https://thutohub-backend-100919532718.us-east4.run.app/generate';

  @override
  void initState() {
    super.initState();
    HttpOverrides.global = MyHttpOverrides(); // Fixes Broken pipe / Handshake error
    _requestPermissions().then((granted) {
      if (granted) {
        _initializeServices();
      } else {
        setState(() {
          _aiResponse = "Camera permission is required.\nPlease enable it in settings.";
        });
      }
    });
  }

  Future<bool> _requestPermissions() async {
    final status = await Permission.camera.request();
    if (status.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Camera permission is required')),
      );
    }
    if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return status.isGranted;
  }

  Future<void> _initializeServices() async {
    try {
      await _cameraService.initialize();
      if (!_cameraService.isInitialized) {
        throw Exception('Camera failed to initialize');
      }
      print('Camera initialized successfully');

      await _tts.setLanguage("en-ZA");
      await _tts.setSpeechRate(0.92);
      await _tts.setVolume(1.0);
      print('TTS ready');
    } catch (e) {
      print('Setup error: $e');
      setState(() {
        _aiResponse = "Camera failed to start.\nTap 'Retry Camera' below.";
      });
    }
  }

  Future<void> _captureAndAsk() async {
    if (_isProcessing) return;

    final question = _textController.text.trim();
    if (question.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please type a question first')),
      );
      return;
    }

    setState(() => _isProcessing = true);

    final appState = Provider.of<AppState>(context, listen: false);
    final grade = appState.selectedGrade ?? 'unknown grade';
    final subject = appState.selectedSubject ?? 'unknown subject';

    final fullPrompt = '''
You are a friendly, patient CAPS-aligned tutor for $grade $subject in South African schools.

Current question: $question

Analyze the homework image if provided. Explain step-by-step clearly and encouragingly.
Use text-based diagrams when helpful (ASCII art, tables, or ```mermaid code blocks).
Keep language simple and age-appropriate.
''';

    try {
      Uint8List? imageBytes;
      final xFile = await _cameraService.controller?.takePicture();
      if (xFile != null) {
        imageBytes = await xFile.readAsBytes();
        print('Single photo captured: ${imageBytes.length} bytes');
      } else {
        setState(() => _aiResponse = "Failed to take photo. Tap 'Retry Camera' and try again.");
        return;
      }

      final imageBase64 = imageBytes != null ? base64Encode(imageBytes) : null;

      final response = await http.post(
        Uri.parse(backendUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'prompt': fullPrompt,
          if (imageBase64 != null) 'image_data': imageBase64,
        }),
      ).timeout(const Duration(seconds: 35));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final aiText = data['text'] ?? "Sorry, I couldn't generate a response.";

        setState(() => _aiResponse = aiText);
        await _tts.speak(aiText);
      } else {
        setState(() => _aiResponse = 'Server error ${response.statusCode}');
        await _tts.speak("Sorry, server issue.");
      }
    } catch (e) {
      setState(() => _aiResponse = 'Connection error: $e');
      await _tts.speak("Sorry, connection error.");
    } finally {
      setState(() => _isProcessing = false);
      _textController.clear();
    }
  }

  @override
  void dispose() {
    _cameraService.dispose();
    _tts.stop();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('${appState.selectedGrade ?? "Select"} • ${appState.selectedSubject ?? "Subject"}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          if (_cameraService.isInitialized)
            CameraPreviewWidget(controller: _cameraService.controller!)
          else
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Camera not available\nTap "Retry Camera" below',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.1), Colors.black.withOpacity(0.8)],
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_aiResponse.isNotEmpty)
                    ResponseDisplay(response: _aiResponse),

                  if (_isProcessing)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: CircularProgressIndicator(color: Colors.white),
                    ),

                  // Text input
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: TextField(
                      controller: _textController,
                      decoration: InputDecoration(
                        hintText: 'Type your question here',
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.9),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onSubmitted: (_) => _captureAndAsk(),
                    ),
                  ),

                  // Single photo capture button
                  ElevatedButton.icon(
                    icon: const Icon(Icons.camera_alt, size: 32),
                    label: const Text('Capture Homework Photo & Send', style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 40),
                      backgroundColor: Colors.deepPurple,
                    ),
                    onPressed: _isProcessing ? null : _captureAndAsk,
                  ),

                  const SizedBox(height: 12),
                  const Text(
                    'Point camera at homework and press the button',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),

                  // Retry Camera button
                  if (!_cameraService.isInitialized)
                    TextButton.icon(
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry Camera'),
                      onPressed: () async {
                        await _cameraService.initialize();
                        setState(() {});
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// SSL Bypass for Cloud Run (fixes Broken pipe / Handshake error)
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}