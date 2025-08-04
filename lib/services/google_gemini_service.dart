import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class GoogleGeminiService {
  final String? _apiKey = dotenv.env['GEMINI_API_KEY'];

  Future<String> getResponse(String userInput) async {
    if (_apiKey == null || _apiKey!.isEmpty) {
      return '⚠️ Gemini API key not found in .env.';
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$_apiKey',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': userInput}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final reply = data['candidates'][0]['content']['parts'][0]['text'];
        return reply.trim();
      } else {
        print('❌ Gemini API Error: ${response.statusCode}');
        print('Body: ${response.body}');
        return '❌ Failed to get a response. Try again later.';
      }
    } catch (e) {
      print('⚠️ Exception: $e');
      return '⚠️ Error occurred. Check your internet or API key.';
    }
  }
}
