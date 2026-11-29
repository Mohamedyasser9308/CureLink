import 'package:curelink/features/chat/data/knowledge/app_knowledge.dart';
import 'package:curelink/features/chat/data/knowledge/app_knowledge_router.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const router = AppKnowledgeRouter();

  group('normalizeForMatching', () {
    test('normalizes Arabic marks, letters, digits, apostrophes and punctuation', () {
      expect(normalizeForMatching('إِضَافَة ١٢٣٤٥٦٧٨٩٠ ۱۲۳۴۵۶۷۸۹۰'),
          'اضافه 1234567890 1234567890');
      expect(normalizeForMatching('أ آ ٱ ى ة'), 'ا ا ا ي ه');
      expect(normalizeForMatching("today's, doses!"), 'todays doses');
      expect(normalizeForMatching('Hello...   there?!'), 'hello there');
    });
  });

  group('matching app knowledge', () {
    test('matches English, Arabic and Egyptian Arabic requests', () {
      expect(router.match('How do I add a medicine?').first.card.id, 'add_medicine');
      expect(router.match('ازاي اضيف دوا جديد؟').first.card.id, 'add_medicine');
      expect(router.match('how do I snooze the reminder').first.card.id, 'reminders');
      expect(router.match('الاشعار مش بيظهر').first.card.id, 'reminders');
      expect(router.match('Where is the SOS button?').first.card.id, 'sos');
      expect(router.match('I want to export my data').first.card.id, 'not_available');
    });

    test('a phrase does not match across an intervening word', () {
      const customRouter = AppKnowledgeRouter(
        cards: [
          AppKnowledgeCard(
            id: 'account_sample',
            keywords: ['reset password'],
            text: 'account',
          ),
          AppKnowledgeCard(
            id: 'medicine_sample',
            keywords: ['add medicine'],
            text: 'medicine',
          ),
        ],
      );
      expect(customRouter.match('reset my password'), isEmpty);
      expect(customRouter.match('reset password').first.card.id, 'account_sample');
    });

    test('the real account keywords match forgot my password', () {
      expect(router.match('I forgot my password').first.card.id, 'account');
    });

    test('does not match health questions, greetings or small talk', () {
      expect(router.match('What is paracetamol used for?'), isEmpty);
      expect(router.match('Is it safe to take ibuprofen with food?'), isEmpty);
      expect(router.match('hello'), isEmpty);
      expect(router.match('مرحبا'), isEmpty);
      expect(router.match('What dose of medicine is safe for a child?'), isEmpty);
    });

    test('ordinary language wording does not match settings', () {
      expect(router.match('Can you explain that in simpler language?'), isEmpty);
      expect(router.match('What is paracetamol in simple language?'), isEmpty);
      expect(router.match('اشرحلي بلغة بسيطة'), isEmpty);
    });

    test('explicit English and Arabic language settings requests match settings', () {
      expect(router.match('How do I change the language?').first.card.id, 'settings');
      expect(router.match('ازاي اغير اللغة').first.card.id, 'settings');
      expect(router.match('غير لغة التطبيق').first.card.id, 'settings');
    });

    test('matches Arabic clitics on phrase edges', () {
      expect(router.match('وبحفظ الدواء').first.card.id, 'add_medicine');
      expect(router.match('وبرفض الطلب').first.card.id, 'connections');
    });

    test('matches reminder troubleshooting and snooze requests', () {
      const messages = [
        'my reminder is not working',
        'How do I snooze?',
        'How do I snooze a dose?',
        'ازاي اعمل تاجيل للجرعة',
        'التذكير مش شغال',
      ];
      for (final message in messages) {
        expect(router.match(message).first.card.id, 'reminders', reason: message);
      }
    });

    test('generic snooze, reminder and hydration questions do not match', () {
      const messages = [
        'Why do people snooze alarms repeatedly?',
        'هل التذكير بشرب الماء مفيد؟',
        'Can you remind me why hydration matters?',
      ];
      for (final message in messages) {
        expect(router.match(message), isEmpty, reason: message);
      }
    });

    test('matches the specified Arabic and Egyptian Arabic phrases', () {
      expect(router.match('ازاي اضيف دوا جديد؟').first.card.id, 'add_medicine');
      expect(router.match('الاشعار مش بيظهر').first.card.id, 'reminders');
      expect(router.match('عايز اغير اللغة').first.card.id, 'settings');
      expect(router.match('ازاي اعمل تسجيل الدخول').first.card.id, 'account');
    });

    test('ordinary single-word topics do not attach knowledge cards', () {
      const messages = [
        'What is the role of insulin in the body?',
        'Is this medicine registered for pediatric use?',
        'What is the recommended vaccine schedule?',
        'How many days are in a calendar year?',
        'Why do people snooze alarms repeatedly?',
        'What are alarm symptoms after a head injury?',
        'Can you remind me why hydration matters?',
        'When should I refill this prescription?',
        'How can I export my lab results?',
        'Can this medicine change the appearance of urine?',
        'What theme should I use for a health presentation?',
        'هل الجدول الغذائي مناسب لمرضى السكري؟',
        'ما جدول التطعيمات للأطفال؟',
        'هل التذكير بشرب الماء مفيد؟',
        'هل يؤثر الدواء على مظهر البول؟',
        'إمتى أعمل ريفيل للدواء؟',
      ];
      for (final message in messages) {
        expect(router.match(message), isEmpty, reason: message);
      }
    });

    test('documents the dose-delay phrase overlap with reminders', () {
      expect(
        router.match('هل تأجيل الجرعة يغير مفعول الدواء؟').first.card.id,
        'reminders',
      );
    });

    test('matches explicit feature requests after removing generic keywords', () {
      const expectedCards = {
        'How do I snooze the reminder?': 'reminders',
        'How do I set a reminder for my medicine?': 'reminders',
        'Where is the calendar page?': 'calendar',
        'How do I open the calendar?': 'calendar',
        'Where can I see my schedule?': 'schedule',
        'I want to change the theme to dark': 'settings',
        'Does the app have refill reminders?': 'not_available',
        'Can I export my data?': 'not_available',
        'How do I choose my role?': 'roles',
        'ازاي اغير الثيم': 'settings',
        'فين صفحة التقويم': 'calendar',
        'الاشعار مش بيظهر': 'reminders',
      };
      for (final entry in expectedCards.entries) {
        expect(router.match(entry.key).first.card.id, entry.value, reason: entry.key);
      }
    });

    test('does not match a three-letter Arabic keyword inside a longer token', () {
      const shortKeywordRouter = AppKnowledgeRouter(
        cards: [
          AppKnowledgeCard(id: 'short', keywords: ['دوا'], text: 'short'),
        ],
      );
      expect(shortKeywordRouter.match('دواسة'), isEmpty);
    });
  });

  group('selection', () {
    test('uses no more than maxCards for a message matching three cards', () {
      const cards = [
        AppKnowledgeCard(id: 'one', keywords: ['alpha'], text: 'one'),
        AppKnowledgeCard(id: 'two', keywords: ['beta'], text: 'two'),
        AppKnowledgeCard(id: 'three', keywords: ['gamma'], text: 'three'),
      ];
      const limited = AppKnowledgeRouter(cards: cards, maxCards: 2, maxChars: 20);
      final selected = limited.select('alpha beta gamma');
      expect(selected.map((card) => card.id), ['one', 'two']);
      expect(selected.fold<int>(0, (sum, card) => sum + card.text.length), lessThanOrEqualTo(20));
    });

    test('skips a later card that would exceed the character budget', () {
      const cards = [
        AppKnowledgeCard(id: 'first', keywords: ['alpha'], text: '1234567'),
        AppKnowledgeCard(id: 'second', keywords: ['beta'], text: '12345'),
      ];
      const budgeted = AppKnowledgeRouter(cards: cards, maxCards: 2, maxChars: 10);
      expect(budgeted.select('alpha beta').map((card) => card.id), ['first']);
    });

    test('carries previous cards only for short marked follow-ups', () {
      expect(
        router.select('and how do I edit it?', previousCardIds: ['add_medicine'])
            .map((card) => card.id),
        ['add_medicine'],
      );
      expect(
        router.select('What is paracetamol?', previousCardIds: ['add_medicine']),
        isEmpty,
      );
    });
  });
}
