import 'package:curelink/features/chat/data/knowledge/app_knowledge.dart';
import 'package:curelink/features/chat/data/models/chat_message.dart';
import 'package:curelink/features/chat/data/services/chat_prompt_builder.dart';
import 'package:flutter_test/flutter_test.dart';

ChatMessage _user(String id, String text) =>
    ChatMessage(id: id, role: ChatMessageRole.user, text: text);

ChatMessage _assistant(String id, String text) =>
    ChatMessage(id: id, role: ChatMessageRole.assistant, text: text);

String _text(Map<String, dynamic> content) =>
    (content['parts'] as List).first['text'] as String;

void main() {
  group('buildSystemInstruction', () {
    test('uses each detail instruction and is deterministic', () {
      for (final level in ChatDetailLevel.values) {
        final first = buildSystemInstruction(level);
        expect(first, contains(level.instruction));
        expect(first, isNot(contains('{DETAIL_LEVEL}')));
        expect(first, contains(appFeatureIndex));
        expect(buildSystemInstruction(level), first);
      }
    });

    test('uses general emergency guidance without digit-based numbers', () {
      final instruction = buildSystemInstruction(ChatDetailLevel.short);
      expect(instruction, contains('local emergency services'));
      expect(instruction, isNot(contains('911')));
      expect(instruction, isNot(contains('112')));
      expect(instruction, isNot(contains('123')));
    });
  });

  group('buildPrompt history', () {
    test('keeps the last window, removes blanks and leading assistant messages', () {
      final result = buildPrompt(
        messages: [
          _user('u0', 'old user'),
          _assistant('a1', 'old assistant'),
          _user('u2', 'older user'),
          _assistant('a3', 'leading one'),
          _assistant('a4', 'leading two'),
          _assistant('a5', 'leading three'),
          _user('u6', 'kept user'),
          _assistant('a7', 'kept assistant'),
          _assistant('blank', '   '),
          _user('u9', 'new latest user'),
        ],
        appLanguageCode: 'en',
      );

      expect(result.contents.map((item) => item['role']), ['user', 'model', 'user']);
      expect(result.contents.map(_text), [
        'kept user',
        'kept assistant',
        'new latest user',
      ]);
      expect(result.contents.first['role'], 'user');
      expect(result.contents.last['role'], 'user');
    });

    test('truncates old assistant text but preserves the latest user text', () {
      final latest = List.filled(1000, 'z').join();
      final result = buildPrompt(
        messages: [
          _user('u1', 'prior question'),
          _assistant('a1', List.filled(40, 'a').join()),
          _user('u2', latest),
        ],
        appLanguageCode: 'en',
        maxCharsPerHistoryMessage: 20,
      );

      expect(_text(result.contents[1]), '${List.filled(20, 'a').join()}…');
      expect(_text(result.contents.last), latest);
    });
  });

  group('APP FACTS', () {
    test('attaches English facts only to the latest user message', () {
      final result = buildPrompt(
        messages: [
          _user('u1', 'Earlier question'),
          _assistant('a1', 'Earlier answer'),
          _user('u2', 'How do I add a medicine?'),
        ],
        appLanguageCode: 'en',
      );

      expect(result.selectedCardIds, contains('add_medicine'));
      expect(_text(result.contents.last), contains('[APP FACTS]'));
      expect(_text(result.contents.last), contains('Medication name'));
      expect(_text(result.contents.first), isNot(contains('[APP FACTS]')));
      expect(_text(result.contents[1]), isNot(contains('[APP FACTS]')));
    });

    test('resolves selected facts in Arabic', () {
      final result = buildPrompt(
        messages: [_user('u1', 'How do I add a medicine?')],
        appLanguageCode: 'ar',
      );

      expect(result.selectedCardIds, contains('add_medicine'));
      expect(_text(result.contents.last), contains('اسم الدواء'));
    });

    test('adds no facts for a general health question', () {
      final result = buildPrompt(
        messages: [_user('u1', 'What is paracetamol used for?')],
        appLanguageCode: 'en',
      );

      expect(result.selectedCardIds, isEmpty);
      expect(_text(result.contents.last), isNot(contains('[APP FACTS]')));
    });

    test('does not modify input messages', () {
      final messages = [
        _user('u1', 'Earlier question'),
        _assistant('a1', 'Earlier answer'),
        _user('u2', 'How do I add a medicine?'),
      ];
      final before = messages
          .map((message) => [message.id, message.role, message.text])
          .toList();

      buildPrompt(messages: messages, appLanguageCode: 'en');

      final after = messages
          .map((message) => [message.id, message.role, message.text])
          .toList();
      expect(after, before);
    });

    test('carries app facts for an eligible follow-up', () {
      final result = buildPrompt(
        messages: [_user('u1', 'and how do I edit it?')],
        appLanguageCode: 'en',
        previousCardIds: ['add_medicine'],
      );

      expect(result.selectedCardIds, ['add_medicine']);
      expect(_text(result.contents.last), contains('[APP FACTS]'));
    });
  });

  test('uses the token cap for each detail level', () {
    expect(ChatDetailLevel.short.maxOutputTokens, 512);
    expect(ChatDetailLevel.balanced.maxOutputTokens, 900);
    expect(ChatDetailLevel.detailed.maxOutputTokens, 1400);

    for (final level in ChatDetailLevel.values) {
      final result = buildPrompt(
        messages: [_user('u1', 'hello')],
        appLanguageCode: 'en',
        level: level,
      );
      expect(result.maxOutputTokens, level.maxOutputTokens);
    }
  });

  test('reports approximate input size and token count', () {
    final result = buildPrompt(
      messages: [_user('u1', 'hello')],
      appLanguageCode: 'en',
    );
    expect(result.approxInputChars, greaterThan(0));
    expect(approxTokens(9), 3);
    expect(approxTokens(0), 0);
  });
}
