import 'dart:async';
import 'dart:convert';

import 'package:curelink/features/chat/data/models/chat_message.dart';
import 'package:curelink/features/chat/data/services/chat_prompt_builder.dart';
import 'package:curelink/features/chat/data/services/gemini_chat_service.dart';
import 'package:curelink/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

http.Response _geminiResponse(String text) {
  return http.Response(
    jsonEncode({
      'candidates': [
        {
          'content': {
            'role': 'model',
            'parts': [
              {'text': text},
            ],
          },
        },
      ],
    }),
    200,
  );
}

Map<String, dynamic> _requestBody(http.Request request) =>
    jsonDecode(request.body) as Map<String, dynamic>;

String _lastUserContentText(http.Request request) {
  final contents = _requestBody(request)['contents'] as List<dynamic>;
  final lastUser = contents.lastWhere((turn) => turn['role'] == 'user');
  return lastUser['parts'][0]['text'] as String;
}

bool _containsMapKey(dynamic value, String key) {
  if (value is Map) {
    return value.containsKey(key) || value.values.any((item) => _containsMapKey(item, key));
  }
  if (value is Iterable) return value.any((item) => _containsMapKey(item, key));
  return false;
}

void main() {
  group('GeminiChatService and ChatCubit', () {
    test('sends previous turns for consecutive fictional prompts', () async {
      final requests = <http.Request>[];
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((request) async {
          requests.add(request);
          return _geminiResponse('General educational reply.');
        }),
      );
      final cubit = ChatCubit(service);
      const prompts = [
        'Hello.',
        'What is Paracetamol used for?',
        'What are its common side effects?',
        'Can you explain that in simpler language?',
        'Explain this in Egyptian Arabic.',
      ];

      for (final prompt in prompts) {
        await cubit.sendMessage(prompt);
        expect(cubit.state.messages.last.role, ChatMessageRole.assistant);
      }

      expect(requests, hasLength(prompts.length));
      expect(requests.last.url.path, contains(GeminiChatService.model));
      expect(requests.last.headers['x-goog-api-key'], 'test-only-key');

      final body = _requestBody(requests.last);
      expect(
        body['systemInstruction']['parts'][0]['text'],
        contains('CureLink'),
      );
      final contents = body['contents'] as List<dynamic>;
      expect(contents, hasLength(5));
      expect(contents.map((turn) => turn['role']).toList(), [
        'user',
        'model',
        'user',
        'model',
        'user',
      ]);
      expect(contents.map((turn) => turn['parts'][0]['text']).toList(), [
        prompts[2],
        'General educational reply.',
        prompts[3],
        'General educational reply.',
        prompts[4],
      ]);
      expect(contents.last['role'], 'user');
      expect(contents.last['parts'][0]['text'], prompts[4]);

      await cubit.close();
    });

    test('cubit defaults to English app facts', () async {
      late http.Request request;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((captured) async {
            request = captured;
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('How do I add a medicine?');

      expect(_lastUserContentText(request), contains('[APP FACTS]'));
      expect(_lastUserContentText(request), contains('Medication name'));
      await cubit.close();
    });

    test('cubit uses Arabic app facts when requested', () async {
      late http.Request request;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((captured) async {
            request = captured;
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage(
        'How do I add a medicine?',
        appLanguageCode: 'ar',
      );

      final lastUserText = _lastUserContentText(request);
      expect(lastUserText, contains('[APP FACTS]'));
      expect(lastUserText, contains('اسم الدواء'));
      expect(lastUserText, isNot(contains('Medication name')));
      await cubit.close();
    });

    test('retry reuses Arabic language stored by the failed send', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            if (requests.length == 1) return http.Response('{}', 500);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage(
        'How do I add a medicine?',
        appLanguageCode: 'ar',
      );
      expect(cubit.state.error, GeminiFailure.server);
      await cubit.retryLastMessage();

      expect(_lastUserContentText(requests[1]), contains('اسم الدواء'));
      expect(
        _lastUserContentText(requests[1]),
        isNot(contains('Medication name')),
      );
      await cubit.close();
    });

    test('retry can override stored Arabic language with English', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            if (requests.length == 1) return http.Response('{}', 500);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage(
        'How do I add a medicine?',
        appLanguageCode: 'ar',
      );
      expect(cubit.state.error, GeminiFailure.server);
      await cubit.retryLastMessage(appLanguageCode: 'en');

      expect(_lastUserContentText(requests[1]), contains('Medication name'));
      expect(_lastUserContentText(requests[1]), isNot(contains('اسم الدواء')));
      await cubit.close();
    });

    test('carries the add-medicine card into an eligible follow-up', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('How do I add a medicine?');
      await cubit.sendMessage('and how do I edit it?');

      expect(_lastUserContentText(requests[1]), contains('[APP FACTS]'));
      expect(_lastUserContentText(requests[1]), contains('Medication name'));
      await cubit.close();
    });

    test('clearing the conversation resets card carry-over', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('How do I add a medicine?');
      cubit.clearConversation();
      await cubit.sendMessage('and how do I edit it?');

      expect(_lastUserContentText(requests[1]), isNot(contains('[APP FACTS]')));
      await cubit.close();
    });

    test('does not carry app facts into a non-follow-up health question', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('How do I add a medicine?');
      await cubit.sendMessage('What is paracetamol used for?');

      expect(_lastUserContentText(requests[1]), isNot(contains('[APP FACTS]')));
      await cubit.close();
    });

    test('a failed follow-up preserves prior card ids for retry', () async {
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            requests.add(request);
            if (requests.length == 2) return http.Response('{}', 500);
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('How do I add a medicine?');
      await cubit.sendMessage('and how do I edit it?');
      expect(cubit.state.error, GeminiFailure.server);
      await cubit.retryLastMessage();

      expect(_lastUserContentText(requests[2]), contains('[APP FACTS]'));
      expect(_lastUserContentText(requests[2]), contains('Medication name'));
      await cubit.close();
    });

    test('a stale response cannot seed card carry-over after clear', () async {
      final pendingResponse = Completer<http.Response>();
      final requests = <http.Request>[];
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) {
            requests.add(request);
            if (requests.length == 1) return pendingResponse.future;
            return Future.value(_geminiResponse('General educational reply.'));
          }),
        ),
      );

      final pendingSend = cubit.sendMessage('How do I add a medicine?');
      await Future<void>.delayed(Duration.zero);
      cubit.clearConversation();
      pendingResponse.complete(_geminiResponse('General educational reply.'));
      await pendingSend;
      await cubit.sendMessage('and how do I edit it?');

      expect(_lastUserContentText(requests[1]), isNot(contains('[APP FACTS]')));
      await cubit.close();
    });

    test('balanced detail level changes requests but emits no setter state', () async {
      late http.Request request;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((captured) async {
            request = captured;
            return _geminiResponse('General educational reply.');
          }),
        ),
      );
      var emissionCount = 0;
      final subscription = cubit.stream.listen((_) => emissionCount++);
      final initialEmissionCount = emissionCount;

      cubit.setDetailLevel(ChatDetailLevel.balanced);
      await Future<void>.delayed(Duration.zero);
      expect(emissionCount, initialEmissionCount);
      await cubit.sendMessage('Hello.');

      final body = _requestBody(request);
      expect(body['generationConfig']['maxOutputTokens'], 900);
      expect(
        body['systemInstruction']['parts'][0]['text'],
        contains('Use a short paragraph or up to 6 short bullets.'),
      );
      await subscription.cancel();
      await cubit.close();
    });

    test('a fresh cubit uses the short output token cap', () async {
      late http.Request request;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((captured) async {
            request = captured;
            return _geminiResponse('General educational reply.');
          }),
        ),
      );

      await cubit.sendMessage('Hello.');

      expect(_requestBody(request)['generationConfig']['maxOutputTokens'], 512);
      await cubit.close();
    });

    test('sends prompt builder defaults without temperature or thinking config', () async {
      late http.Request request;
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((captured) async {
          request = captured;
          return _geminiResponse('General educational reply.');
        }),
      );

      await service.generateReply([
        const ChatMessage(
          id: '1',
          role: ChatMessageRole.user,
          text: 'Hello.',
        ),
      ]);

      final body = _requestBody(request);
      final systemText = body['systemInstruction']['parts'][0]['text'] as String;
      final generationConfig = body['generationConfig'] as Map<String, dynamic>;
      expect(systemText, contains('CureLink Assistant'));
      expect(systemText, contains('local emergency services'));
      expect(generationConfig['maxOutputTokens'], 512);
      expect(generationConfig.containsKey('temperature'), isFalse);
      expect(_containsMapKey(body, 'thinkingConfig'), isFalse);
      service.close();
    });

    test('sends the selected output token cap for balanced and detailed replies', () async {
      final requests = <http.Request>[];
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((request) async {
          requests.add(request);
          return _geminiResponse('General educational reply.');
        }),
      );
      const history = [
        ChatMessage(id: '1', role: ChatMessageRole.user, text: 'Hello.'),
      ];

      await service.generateReplyWithDetails(
        history,
        detailLevel: ChatDetailLevel.balanced,
      );
      await service.generateReplyWithDetails(
        history,
        detailLevel: ChatDetailLevel.detailed,
      );

      expect(_requestBody(requests[0])['generationConfig']['maxOutputTokens'], 900);
      expect(_requestBody(requests[1])['generationConfig']['maxOutputTokens'], 1400);
      service.close();
    });

    test('attaches localized app facts and returns their card ids', () async {
      final requests = <http.Request>[];
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((request) async {
          requests.add(request);
          return _geminiResponse('General educational reply.');
        }),
      );
      const history = [
        ChatMessage(
          id: '1',
          role: ChatMessageRole.user,
          text: 'How do I add a medicine?',
        ),
      ];

      final arabicReply = await service.generateReplyWithDetails(
        history,
        appLanguageCode: 'ar',
      );
      final arabicContents = _requestBody(requests[0])['contents'] as List<dynamic>;
      expect(arabicContents.last['parts'][0]['text'], contains('[APP FACTS]'));
      expect(arabicContents.last['parts'][0]['text'], contains('اسم الدواء'));
      expect(arabicReply.selectedCardIds, contains('add_medicine'));

      final englishReply = await service.generateReplyWithDetails(
        history,
        appLanguageCode: 'en',
      );
      final englishContents = _requestBody(requests[1])['contents'] as List<dynamic>;
      expect(englishContents.last['parts'][0]['text'], contains('Medication name'));
      expect(englishReply.selectedCardIds, contains('add_medicine'));
      service.close();
    });

    test('does not store app facts in earlier conversation messages', () async {
      final requests = <http.Request>[];
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((request) async {
          requests.add(request);
          return _geminiResponse('General educational reply.');
        }),
      );
      final history = <ChatMessage>[
        const ChatMessage(
          id: '1',
          role: ChatMessageRole.user,
          text: 'How do I add a medicine?',
        ),
      ];

      final firstReply = await service.generateReplyWithDetails(history);
      expect(firstReply.selectedCardIds, contains('add_medicine'));
      history.add(
        const ChatMessage(
          id: '2',
          role: ChatMessageRole.assistant,
          text: 'General educational reply.',
        ),
      );
      history.add(
        const ChatMessage(
          id: '3',
          role: ChatMessageRole.user,
          text: 'What is on my schedule?',
        ),
      );
      await service.generateReplyWithDetails(history);

      final contents = _requestBody(requests[1])['contents'] as List<dynamic>;
      expect(contents.first['role'], 'user');
      expect(contents.first['parts'][0]['text'], 'How do I add a medicine?');
      expect(contents.first['parts'][0]['text'], isNot(contains('[APP FACTS]')));
      service.close();
    });

    test('leaves app facts out of a general health reply', () async {
      late http.Request request;
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((captured) async {
          request = captured;
          return _geminiResponse('General educational reply.');
        }),
      );

      final reply = await service.generateReplyWithDetails([
        const ChatMessage(
          id: '1',
          role: ChatMessageRole.user,
          text: 'What is paracetamol used for?',
        ),
      ]);

      final contents = _requestBody(request)['contents'] as List<dynamic>;
      expect(reply.selectedCardIds, isEmpty);
      expect(contents.last['parts'][0]['text'], isNot(contains('[APP FACTS]')));
      service.close();
    });

    test(
      'rate limit can be retried without duplicating the user turn',
      () async {
        var requestCount = 0;
        final service = GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((_) async {
            requestCount++;
            if (requestCount == 1) {
              return http.Response('{}', 429);
            }
            return _geminiResponse('General educational reply.');
          }),
        );
        final cubit = ChatCubit(service);

        await cubit.sendMessage('Fictional test question.');
        expect(cubit.state.error, GeminiFailure.rateLimit);
        expect(cubit.state.messages, hasLength(1));

        await cubit.retryLastMessage();
        expect(cubit.state.error, isNull);
        expect(cubit.state.messages, hasLength(2));
        expect(requestCount, 2);

        await cubit.close();
      },
    );

    test('duplicate sends are ignored while a request is in flight', () async {
      final response = Completer<http.Response>();
      var requestCount = 0;
      final service = GeminiChatService(
        apiKey: 'test-only-key',
        client: MockClient((_) {
          requestCount++;
          return response.future;
        }),
      );
      final cubit = ChatCubit(service);

      final firstSend = cubit.sendMessage('Hello.');
      await Future<void>.delayed(Duration.zero);
      await cubit.sendMessage('Duplicate should be ignored.');
      expect(requestCount, 1);
      expect(cubit.state.messages, hasLength(1));

      response.complete(_geminiResponse('Hello.'));
      await firstSend;
      expect(cubit.state.messages, hasLength(2));
      await cubit.close();
    });

    test('clearing the session ignores an in-flight response', () async {
      final response = Completer<http.Response>();
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((_) => response.future),
        ),
      );

      final pendingSend = cubit.sendMessage('Fictional session question.');
      await Future<void>.delayed(Duration.zero);
      cubit.clearConversation();
      response.complete(_geminiResponse('This response must be discarded.'));
      await pendingSend;

      expect(cubit.state.messages, isEmpty);
      expect(cubit.state.isLoading, isFalse);
      await cubit.close();
    });

    test(
      'maps invalid key, rate limit, server, and network failures',
      () async {
        for (final entry in {
          401: GeminiFailure.invalidApiKey,
          429: GeminiFailure.rateLimit,
          503: GeminiFailure.server,
        }.entries) {
          final service = GeminiChatService(
            apiKey: 'test-only-key',
            client: MockClient((_) async => http.Response('{}', entry.key)),
          );
          await expectLater(
            service.generateReply([
              const ChatMessage(
                id: '1',
                role: ChatMessageRole.user,
                text: 'Fictional test question.',
              ),
            ]),
            throwsA(
              isA<GeminiServiceException>().having(
                (error) => error.failure,
                'failure',
                entry.value,
              ),
            ),
          );
          service.close();
        }

        final networkService = GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((_) async {
          throw http.ClientException('offline');
          }),
        );
        await expectLater(
          networkService.generateReply([
            const ChatMessage(
              id: '1',
              role: ChatMessageRole.user,
              text: 'Fictional test question.',
            ),
          ]),
          throwsA(
            isA<GeminiServiceException>().having(
              (error) => error.failure,
              'failure',
              GeminiFailure.network,
            ),
          ),
        );
        networkService.close();
      },
    );

    test('rejects missing API key without sending an HTTP request', () async {
      var requestCount = 0;
      final service = GeminiChatService(
        apiKey: 'YOUR_API_KEY',
        client: MockClient((_) async {
          requestCount++;
          return _geminiResponse('Should not be requested.');
        }),
      );

      await expectLater(
        service.generateReply([
          const ChatMessage(
            id: '1',
            role: ChatMessageRole.user,
            text: 'Fictional test question.',
          ),
        ]),
        throwsA(
          isA<GeminiServiceException>().having(
            (error) => error.failure,
            'failure',
            GeminiFailure.missingApiKey,
          ),
        ),
      );
      expect(requestCount, 0);
      service.close();
    });

    test('empty messages do not enter the conversation', () async {
      var requestCount = 0;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((_) async {
            requestCount++;
            return _geminiResponse('Unused.');
          }),
        ),
      );

      await cubit.sendMessage('   ');
      expect(cubit.state.messages, isEmpty);
      expect(requestCount, 0);
      await cubit.close();
    });
  });
}
