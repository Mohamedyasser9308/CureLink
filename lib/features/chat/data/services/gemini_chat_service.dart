import 'dart:async';
import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/chat_message.dart';

enum GeminiFailure {
  missingApiKey,
  invalidApiKey,
  rateLimit,
  server,
  network,
  timeout,
  invalidResponse,
  request,
}

class GeminiServiceException implements Exception {
  const GeminiServiceException(this.failure);

  final GeminiFailure failure;
}

class GeminiChatService {
  GeminiChatService({http.Client? client, String? apiKey})
    : _client = client ?? http.Client(),
      _apiKey = apiKey ?? dotenv.maybeGet('GEMINI_API_KEY')?.trim() ?? '';

  static const String model = 'gemini-3.5-flash-lite';
  static const Duration requestTimeout = Duration(seconds: 45);

  static const String systemInstruction = '''
You are CureLink's health education assistant. You are not a doctor and must
never claim to be one. Provide general health education in simple terms, using
English, Arabic, or Egyptian Arabic according to the user's language. Do not
diagnose, prescribe, or recommend starting, stopping, or changing medication
or doses. Encourage users to consult a qualified healthcare professional for
personal medical decisions. If the user describes a possible emergency, advise
them to seek immediate local emergency medical assistance. Do not invent
patient records, sources, or citations. No verified patient-specific records
are supplied in this demo; clearly distinguish general information from
verified personal data and say when something is unknown.
''';

  static final Uri _endpoint = Uri.https(
    'generativelanguage.googleapis.com',
    '/v1beta/models/$model:generateContent',
  );

  final http.Client _client;
  final String _apiKey;

  Future<String> generateReply(List<ChatMessage> history) async {
    if (_apiKey.isEmpty || _apiKey == 'YOUR_API_KEY') {
      throw const GeminiServiceException(GeminiFailure.missingApiKey);
    }

    final contents = history
        .where((message) => message.text.trim().isNotEmpty)
        .map(
          (message) => {
            'role': message.isFromUser ? 'user' : 'model',
            'parts': [
              {'text': message.text},
            ],
          },
        )
        .toList(growable: false);

    if (contents.isEmpty) {
      throw const GeminiServiceException(GeminiFailure.request);
    }

    late final http.Response response;
    try {
      response = await _client
          .post(
            _endpoint,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': _apiKey,
            },
            body: jsonEncode({
              'systemInstruction': {
                'parts': [
                  {'text': systemInstruction},
                ],
              },
              'contents': contents,
              'generationConfig': {'temperature': 0.4, 'maxOutputTokens': 1024},
            }),
          )
          .timeout(requestTimeout);
    } on TimeoutException {
      throw const GeminiServiceException(GeminiFailure.timeout);
    } on http.ClientException {
      throw const GeminiServiceException(GeminiFailure.network);
    } catch (_) {
      throw const GeminiServiceException(GeminiFailure.network);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw GeminiServiceException(_failureForStatus(response.statusCode));
    }

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Invalid response object.');
      }

      final candidates = decoded['candidates'];
      if (candidates is! List || candidates.isEmpty) {
        throw const FormatException('Missing response candidates.');
      }

      final content = candidates.first['content'];
      if (content is! Map<String, dynamic>) {
        throw const FormatException('Missing response content.');
      }

      final parts = content['parts'];
      if (parts is! List) {
        throw const FormatException('Missing response parts.');
      }

      final text = parts
          .whereType<Map<String, dynamic>>()
          .map((part) => part['text'])
          .whereType<String>()
          .join()
          .trim();

      if (text.isEmpty) {
        throw const FormatException('Empty response text.');
      }

      return text;
    } on FormatException {
      throw const GeminiServiceException(GeminiFailure.invalidResponse);
    } on TypeError {
      throw const GeminiServiceException(GeminiFailure.invalidResponse);
    }
  }

  GeminiFailure _failureForStatus(int statusCode) {
    if (statusCode == 400 ||
        statusCode == 401 ||
        statusCode == 403 ||
        statusCode == 404) {
      return GeminiFailure.invalidApiKey;
    }
    if (statusCode == 429) return GeminiFailure.rateLimit;
    if (statusCode >= 500) return GeminiFailure.server;
    return GeminiFailure.request;
  }

  void close() => _client.close();
}
