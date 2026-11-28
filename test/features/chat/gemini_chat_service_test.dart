import 'dart:async';
import 'dart:convert';

import 'package:curelink/features/chat/data/models/chat_message.dart';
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

      final body = jsonDecode(requests.last.body) as Map<String, dynamic>;
      expect(
        body['systemInstruction']['parts'][0]['text'],
        contains('CureLink'),
      );
      final contents = body['contents'] as List<dynamic>;
      expect(contents, hasLength(prompts.length * 2 - 1));
      expect(contents.map((turn) => turn['parts'][0]['text']).toList(), [
        for (final prompt in prompts.take(prompts.length - 1)) ...[
          prompt,
          'General educational reply.',
        ],
        prompts.last,
      ]);

      await cubit.close();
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
