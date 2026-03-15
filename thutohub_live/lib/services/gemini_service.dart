import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/constants.dart';

class GeminiService {
  static final GeminiService _instance = GeminiService._internal();
  factory GeminiService() => _instance;
  GeminiService._internal();

  late final GenerativeModel _model;

  void initialize() {
    final apiKey = geminiApiKey;
    _model = GenerativeModel(
      model: 'gemini-1.5-flash', // or gemini-1.5-pro if quota allows
      apiKey: apiKey,
      generationConfig: GenerationConfig(
        temperature: 0.7,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: 8192,
      ),
      systemInstruction: Content.system(tutorSystemPrompt),
    );
  }

  Future<String> generateResponse({
    required String textPrompt,
    List<Part>? imageParts, // from camera snapshot
  }) async {
    final content = [
      Content.text(textPrompt),
      if (imageParts != null) ...imageParts,
    ];

    final response = await _model.generateContent(content);
    return response.text ?? "Sorry, I couldn't generate a response.";
  }

  // For future: add streaming version
  // Stream<GenerateContentResponse> generateStream(...) => _model.generateContentStream(...);
}