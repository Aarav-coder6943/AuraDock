import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class AIService {
  final String _apiKey;
  final String _baseUrl = 'https://api.openai.com/v1/chat/completions';

  AIService(this._apiKey);

  Future<String> sendMessage(String message, {List<Map<String, String>>? context}) async {
    try {
      final messages = <Map<String, String>>[
        {
          'role': 'system',
          'content':
              'You are Aura AI, an assistant integrated into a Windows desktop launcher. '
                  'You can help users launch apps, search files, answer questions, and control the launcher. '
                  'Keep responses concise and helpful.',
        },
        ...?context,
        {'role': 'user', 'content': message},
      ];

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini',
          'messages': messages,
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] as String;
      }
      return 'Sorry, I encountered an error processing your request.';
    } catch (e) {
      debugPrint('AI Service error: $e');
      return 'I apologize, but I am having trouble connecting right now. '
          'Please check your connection and API key.';
    }
  }

  String parseCommand(String message) {
    final lower = message.toLowerCase();
    if (lower.startsWith('open ')) {
      final appName = message.substring(5).trim();
      return 'LAUNCH:$appName';
    }
    if (lower.startsWith('launch ')) {
      final appName = message.substring(7).trim();
      return 'LAUNCH:$appName';
    }
    if (lower.startsWith('start ')) {
      final appName = message.substring(6).trim();
      return 'LAUNCH:$appName';
    }
    if (lower.startsWith('search ')) {
      final query = message.substring(7).trim();
      return 'SEARCH:$query';
    }
    if (lower.contains('summarize') || lower.contains('clipboard')) {
      return 'SUMMARIZE_CLIPBOARD';
    }
    return 'CHAT';
  }
}
