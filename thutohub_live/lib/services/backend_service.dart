import 'dart:convert';
import 'package:http/http.dart' as http;

class BackendService {
  static const String baseUrl = 'https://thutohub-backend-100919532718.us-central1.a.run.app';

  Future<String> generateResponse({
    required String prompt,
    String? imageBase64, // optional base64 jpeg from camera
  }) async {
    final uri = Uri.parse('$baseUrl/generate');

    final body = <String, dynamic>{
      'prompt': prompt,
    };

    if (imageBase64 != null) {
      body['image_data'] = imageBase64;
    }

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['text'] ?? 'No response from tutor';
    } else {
      throw Exception('Backend error: ${response.statusCode} - ${response.body}');
    }
  }
}