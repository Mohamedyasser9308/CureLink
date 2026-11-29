import 'package:flutter_test/flutter_test.dart';
import 'package:curelink/features/chat/data/knowledge/app_knowledge.dart';

void main() {
  test('contains fourteen uniquely identified cards with keywords', () {
    expect(appKnowledgeCards, hasLength(14));
    final ids = appKnowledgeCards.map((card) => card.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
    for (final card in appKnowledgeCards) {
      expect(card.id, isNotEmpty);
      expect(card.keywords.length, greaterThanOrEqualTo(5));
    }
  });

  test('resolves every placeholder for English and Arabic', () {
    final placeholder = RegExp(r'\{\{([^|{}]+)\|([^|{}]+)\}\}');
    for (final card in appKnowledgeCards) {
      for (final match in placeholder.allMatches(card.text)) {
        expect(match.group(1)!.trim(), isNotEmpty);
        expect(match.group(2)!.trim(), isNotEmpty);
      }
      for (final language in ['en', 'ar']) {
        final resolved = resolveCardText(card.text, language);
        expect(resolved, isNot(contains('{{')));
        expect(resolved, isNot(contains('}}')));
        expect(resolved.length, lessThanOrEqualTo(700));
      }
    }
  });

  test('selects requested language from a placeholder', () {
    const sample = 'Hello {{Home|الرئيسية}}';
    expect(resolveCardText(sample, 'en'), 'Hello Home');
    expect(resolveCardText(sample, 'ar'), 'Hello الرئيسية');
  });

  test('feature index is present and under 600 characters', () {
    expect(appFeatureIndex, isNotEmpty);
    expect(appFeatureIndex.length, lessThan(600));
  });
}
