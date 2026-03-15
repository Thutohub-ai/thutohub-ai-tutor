import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';

class LiveTutorService with ChangeNotifier {
  WebSocketChannel? _channel;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  bool _isConnected = false;
  bool _isRecording = false;

  final String wsUrl = 'wss://your-thutohub-backend-abc.a.run.app/live';  // from Cloud Run

  Future<void> connect() async {
    if (_isConnected) return;

    _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

    _channel!.stream.listen(
      (message) {
        // Handle text / audio chunks from backend
        final data = jsonDecode(message as String);
        if (data['type'] == 'text') {
          // Show transcript
          notifyListeners(); // or use stream controller
        } else if (data['type'] == 'audio') {
          final bytes = base64Decode(data['content']);
          _playAudioChunk(bytes);
        }
      },
      onError: (error) => print('WS error: $error'),
      onDone: () => _isConnected = false,
    );

    _isConnected = true;
  }

  Future<void> startSpeaking() async {
    if (!_isConnected) await connect();

    if (await _recorder.hasPermission()) {
      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bit,
          sampleRate: 16000,
          numChannels: 1,
        ),
      );

      _isRecording = true;
      notifyListeners();

      _recorder.recordStream.listen((chunk) {
        // Send PCM bytes to backend via WS
        _channel?.sink.add(jsonEncode({
          'type': 'audio',
          'content': base64Encode(chunk),
        }));
      });
    }
  }

  Future<void> stopSpeaking() async {
    if (_isRecording) {
      await _recorder.stop();
      _isRecording = false;
      notifyListeners();
      // Optionally send {'type': 'interrupt'} or end turn
    }
  }

  void _playAudioChunk(Uint8List bytes) async {
    // Buffer and play PCM chunks (just_audio supports custom sources)
    // For MVP: concatenate small chunks or use AudioSource.byteStream
    await _player.setAudioSource(/* PCM source */);
    _player.play();
  }

  void disconnect() {
    _channel?.sink.close();
    _recorder.dispose();
    _player.dispose();
  }
}