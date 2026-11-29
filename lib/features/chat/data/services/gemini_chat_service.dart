import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'chat_prompt_builder.dart';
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

class ChatReply {
  final String text;
  final List<String> selectedCardIds;

  const ChatReply({required this.text, this.selectedCardIds = const []});
}

class GeminiChatService {
  GeminiChatService({http.Client? client, String? apiKey})
    : _client = client ?? http.Client(),
      _apiKey = apiKey ?? dotenv.maybeGet('GEMINI_API_KEY')?.trim() ?? '';

  static const String model = 'gemini-3.5-flash-lite';
  static const Duration requestTimeout = Duration(seconds: 45);

  static final Uri _endpoint = Uri.https(
    'generativelanguage.googleapis.com',
    '/v1beta/models/$model:generateContent',
  );

  final http.Client _client;
  final String _apiKey;

  Future<String> generateReply(List<ChatMessage> history) async {
    return (await generateReplyWithDetails(history)).text;
  }

  Future<ChatReply> generateReplyWithDetails(
    List<ChatMessage> history, {
    String appLanguageCode = 'en',
    ChatDetailLevel detailLevel = ChatDetailLevel.short,
    List<String> previousCardIds = const [],
  }) async {
    if (_apiKey.isEmpty || _apiKey == 'YOUR_API_KEY') {
      throw const GeminiServiceException(GeminiFailure.missingApiKey);
    }

    final built = buildPrompt(
      messages: history,
      appLanguageCode: appLanguageCode,
      level: detailLevel,
      previousCardIds: previousCardIds,
    );

    if (built.contents.isEmpty) {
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
                  {'text': built.systemInstruction},
                ],
              },
              'contents': built.contents,
              'generationConfig': {'maxOutputTokens': built.maxOutputTokens},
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

      _logTokenUsage(decoded, built);
      return ChatReply(text: text, selectedCardIds: built.selectedCardIds);
    } on FormatException {
      throw const GeminiServiceException(GeminiFailure.invalidResponse);
    } on TypeError {
      throw const GeminiServiceException(GeminiFailure.invalidResponse);
    }
  }

  void _logTokenUsage(Map<String, dynamic> decoded, PromptBuild built) {
    if (!kDebugMode) return;
    try {
      final usage = decoded['usageMetadata'];
      final usageMap = usage is Map ? usage : const <Object?, Object?>{};
      final candidates = decoded['candidates'];
      Object? finishReason;
      if (candidates is List && candidates.isNotEmpty && candidates.first is Map) {
        finishReason = (candidates.first as Map)['finishReason'];
      }

      String tokenCount(Object? value) => value is num ? value.toString() : '?';
      final finish = finishReason is String && finishReason.isNotEmpty
          ? finishReason
          : '?';
      final cards = built.selectedCardIds.isEmpty
          ? 'none'
          : built.selectedCardIds.join(',');

      debugPrint(
        '[ChatTokens] prompt=${tokenCount(usageMap['promptTokenCount'])} '
        'output=${tokenCount(usageMap['candidatesTokenCount'])} '
        'thoughts=${tokenCount(usageMap['thoughtsTokenCount'])} '
        'total=${tokenCount(usageMap['totalTokenCount'])} '
        'finish=$finish cards=$cards '
        'approxInput=${approxTokens(built.approxInputChars)}',
      );
    } catch (_) {
      // Token metadata is optional and must never affect a successful reply.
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
