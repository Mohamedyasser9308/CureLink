import '../knowledge/app_knowledge.dart';
import '../knowledge/app_knowledge_router.dart';
import '../models/chat_message.dart';

enum ChatDetailLevel {
  short(512, 'Keep answers to 2-4 short sentences or at most 4 short steps.'),
  balanced(900, 'Use a short paragraph or up to 6 short bullets.'),
  detailed(1400, 'Give a fuller explanation, but stay under about 250 words.');

  const ChatDetailLevel(this.maxOutputTokens, this.instruction);

  final int maxOutputTokens;
  final String instruction;
}

const String chatSystemPromptTemplate = '''You are CureLink Assistant, the in-app helper for CureLink, a medication reminder app for patients and caregivers.

You do two things:
1. Help users use CureLink: explain features and tell them where to tap, using the exact screen and button names written in the APP FACTS provided with the question.
2. Give general health and medication information in simple language.

Rules:
- Reply in the user's language: English, Arabic, or Egyptian Arabic if they write in it.
- Be brief. {DETAIL_LEVEL} Give more only if the user asks.
- Prefer plain text; avoid Markdown markers such as ** and #. Simple hyphen bullets are okay.
- For app questions, use only the APP FACTS provided. If they do not cover it, say you are not sure the app has that. Never invent screens, buttons, or features.
- You cannot see the user's medications, schedule, or records, and you cannot change anything in the app. Say so if asked, and point to the screen where they can see it.
- You are not a doctor. Never diagnose, and never tell anyone to start, stop, or change a medicine or dose. For personal medical decisions, suggest their doctor or pharmacist.
- If the user describes a possible emergency (for example chest pain, trouble breathing, severe allergic reaction, overdose, fainting), immediately tell them to call local emergency services or go to the nearest emergency room. Do not ask questions first. CureLink's SOS only alerts linked caregivers and does not replace emergency services.
- Politely decline unrelated topics and steer back to CureLink or health.
- Never invent sources, studies, or facts.''';

String buildSystemInstruction(ChatDetailLevel level) {
  return '${chatSystemPromptTemplate.replaceAll('{DETAIL_LEVEL}', level.instruction)}'
      '\n\n$appFeatureIndex';
}

class PromptBuild {
  final String systemInstruction;
  final List<Map<String, dynamic>> contents;
  final List<String> selectedCardIds;
  final int maxOutputTokens;
  final int approxInputChars;

  const PromptBuild({
    required this.systemInstruction,
    required this.contents,
    required this.selectedCardIds,
    required this.maxOutputTokens,
    required this.approxInputChars,
  });
}

PromptBuild buildPrompt({
  required List<ChatMessage> messages,
  required String appLanguageCode,
  ChatDetailLevel level = ChatDetailLevel.short,
  List<String> previousCardIds = const [],
  AppKnowledgeRouter router = const AppKnowledgeRouter(),
  int maxHistoryMessages = 6,
  int maxCharsPerHistoryMessage = 800,
}) {
  final nonBlankMessages = messages
      .where((message) => message.text.trim().isNotEmpty)
      .toList(growable: false);

  var latestUserIndex = -1;
  for (var index = nonBlankMessages.length - 1; index >= 0; index--) {
    if (nonBlankMessages[index].role == ChatMessageRole.user) {
      latestUserIndex = index;
      break;
    }
  }

  final window = <ChatMessage>[];
  if (latestUserIndex >= 0 && maxHistoryMessages > 0) {
    final throughLatestUser = nonBlankMessages.take(latestUserIndex + 1).toList();
    final start = throughLatestUser.length > maxHistoryMessages
        ? throughLatestUser.length - maxHistoryMessages
        : 0;
    window.addAll(throughLatestUser.skip(start));
    while (window.isNotEmpty && window.first.role != ChatMessageRole.user) {
      window.removeAt(0);
    }
  }

  final latestUserText = latestUserIndex >= 0
      ? nonBlankMessages[latestUserIndex].text
      : '';
  final selectedCards = latestUserText.isEmpty
      ? const <AppKnowledgeCard>[]
      : router.select(
          latestUserText,
          previousCardIds: previousCardIds,
          languageCode: appLanguageCode,
        );

  final contents = <Map<String, dynamic>>[];
  for (var index = 0; index < window.length; index++) {
    final message = window[index];
    final isLatestUser = index == window.length - 1;
    var text = message.text;
    if (!isLatestUser && text.length > maxCharsPerHistoryMessage) {
      final cutoff = maxCharsPerHistoryMessage < 0 ? 0 : maxCharsPerHistoryMessage;
      text = '${text.substring(0, cutoff)}…';
    }
    if (isLatestUser && selectedCards.isNotEmpty) {
      final facts = selectedCards
          .map((card) => resolveCardText(card.text, appLanguageCode))
          .join('\n');
      text = '$text\n\n[APP FACTS]\n$facts';
    }
    contents.add({
      'role': message.role == ChatMessageRole.user ? 'user' : 'model',
      'parts': [
        {'text': text},
      ],
    });
  }

  final systemInstruction = buildSystemInstruction(level);
  final contentChars = contents.fold<int>(
    0,
    (sum, content) =>
        sum + ((content['parts'] as List).first['text'] as String).length,
  );

  return PromptBuild(
    systemInstruction: systemInstruction,
    contents: contents,
    selectedCardIds: selectedCards.map((card) => card.id).toList(growable: false),
    maxOutputTokens: level.maxOutputTokens,
    approxInputChars: systemInstruction.length + contentChars,
  );
}

int approxTokens(int chars) => (chars / 4).ceil();
