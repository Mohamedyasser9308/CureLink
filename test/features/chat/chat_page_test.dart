import 'dart:convert';

import 'package:curelink/features/chat/data/constants/chat_opening_message.dart';
import 'package:curelink/features/chat/data/services/gemini_chat_service.dart';
import 'package:curelink/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:curelink/features/chat/presentation/pages/chat_page.dart';
import 'package:curelink/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

http.Response _response(String text) => http.Response(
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

Map<String, dynamic> _body(http.Request request) =>
    jsonDecode(request.body) as Map<String, dynamic>;

Widget _chatApp(ChatCubit cubit, String languageCode) => MaterialApp(
  locale: Locale(languageCode),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: BlocProvider.value(value: cubit, child: const ChatPage()),
);

bool _hasBoldText(InlineSpan span, String text) {
  if (span is TextSpan) {
    if (span.text == text && span.style?.fontWeight == FontWeight.bold) {
      return true;
    }
    return span.children?.any((child) => _hasBoldText(child, text)) ?? false;
  }
  return false;
}

void main() {
  testWidgets('shows one English opening message while conversation is empty', (
    tester,
  ) async {
    final cubit = ChatCubit(GeminiChatService(apiKey: 'test-only-key'));
    await tester.pumpWidget(_chatApp(cubit, 'en'));
    await tester.pump();

    expect(find.text(chatOpeningMessageEnglish), findsOneWidget);
    await tester.pumpWidget(_chatApp(cubit, 'en'));
    await tester.pump();
    expect(find.text(chatOpeningMessageEnglish), findsOneWidget);
    await cubit.close();
  });

  testWidgets('shows one Arabic opening message while conversation is empty', (
    tester,
  ) async {
    final cubit = ChatCubit(GeminiChatService(apiKey: 'test-only-key'));
    await tester.pumpWidget(_chatApp(cubit, 'ar'));
    await tester.pump();

    expect(find.text(chatOpeningMessageArabic), findsOneWidget);
    await cubit.close();
  });

  testWidgets(
    'opening message follows locale changes and reappears after clear',
    (tester) async {
      final cubit = ChatCubit(GeminiChatService(apiKey: 'test-only-key'));
      await tester.pumpWidget(_chatApp(cubit, 'en'));
      await tester.pump();
      expect(find.text(chatOpeningMessageEnglish), findsOneWidget);

      await tester.pumpWidget(_chatApp(cubit, 'ar'));
      await tester.pump();
      expect(find.text(chatOpeningMessageEnglish), findsNothing);
      expect(find.text(chatOpeningMessageArabic), findsOneWidget);

      cubit.clearConversation();
      await tester.pump();
      expect(find.text(chatOpeningMessageArabic), findsOneWidget);
      await cubit.close();
    },
  );

  testWidgets(
    'opening message stays out of API history and formatting is assistant-only',
    (tester) async {
      late http.Request capturedRequest;
      final cubit = ChatCubit(
        GeminiChatService(
          apiKey: 'test-only-key',
          client: MockClient((request) async {
            capturedRequest = request;
            return _response('Here is **bold**.\n- First item\n- Second item');
          }),
        ),
      );
      await tester.pumpWidget(_chatApp(cubit, 'en'));
      await tester.pump();
      expect(find.text(chatOpeningMessageEnglish), findsOneWidget);

      const userText = 'Keep **these** asterisks.';
      await tester.enterText(find.byType(TextField), userText);
      await tester.tap(find.byIcon(Icons.send_rounded));
      await tester.pumpAndSettle();

      final contents = _body(capturedRequest)['contents'] as List<dynamic>;
      final sentText = contents
          .expand((turn) => turn['parts'] as List<dynamic>)
          .map((part) => part['text'] as String)
          .join('\n');
      expect(sentText, contains(userText));
      expect(sentText, isNot(contains(chatOpeningMessageEnglish)));

      expect(
        find.byWidgetPredicate(
          (widget) => widget is SelectableText && widget.data == userText,
        ),
        findsOneWidget,
      );
      final richTexts = tester.widgetList<RichText>(find.byType(RichText));
      expect(
        richTexts.any((richText) => _hasBoldText(richText.text, 'bold')),
        isTrue,
      );
      expect(
        richTexts.any(
          (richText) => richText.text.toPlainText().contains('Here is bold.'),
        ),
        isTrue,
      );
      expect(
        richTexts.any(
          (richText) => richText.text.toPlainText().contains(
            '• First item\n• Second item',
          ),
        ),
        isTrue,
      );
      expect(
        richTexts.any(
          (richText) =>
              richText.text.toPlainText().contains('Here is **bold**.'),
        ),
        isFalse,
      );
      await cubit.close();
    },
  );
}
