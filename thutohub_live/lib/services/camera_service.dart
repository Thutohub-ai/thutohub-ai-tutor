import 'dart:typed_data';
import 'dart:convert'; // for base64Encode
import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  bool _isInitialized = false;

  Future<void> initialize() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      print('No cameras available');
      return;
    }

    // Use back camera (usually index 0)
    _controller = CameraController(
      cameras[0],
      ResolutionPreset.low, // balance quality vs speed
      enableAudio: false,
    );

    try {
      await _controller!.initialize();
      _isInitialized = true;
      print('Camera initialized successfully');
    } catch (e) {
      print('Camera initialization error: $e');
    }
  }

  bool get isInitialized => _isInitialized;

  CameraController? get controller => _controller;

  /// Capture current camera frame as raw bytes (for backend)
  Future<Uint8List?> captureImageBytes() async {
    if (!_isInitialized || _controller == null || !_controller!.value.isInitialized) {
      print('Camera not ready');
      return null;
    }

    try {
      final xFile = await _controller!.takePicture();
      final bytes = await xFile.readAsBytes();
      return bytes;
    } catch (e) {
      print('Camera capture error: $e');
      return null;
    }
  }

  /// Convenience method: capture and return base64 string (ready for HTTP JSON)
  Future<String?> captureImageBase64() async {
    final bytes = await captureImageBytes();
    if (bytes == null) return null;
    return base64Encode(bytes);
  }

  void dispose() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
  }
}