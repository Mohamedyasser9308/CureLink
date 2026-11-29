const String chatOpeningMessageEnglish =
    "Hi, I'm Cura AI Assistant.\n"
    'I can help you use CureLink, find features, and learn general health information; I cannot diagnose.\n'
    'How can I help?';

const String chatOpeningMessageArabic =
    'أهلاً انا كورا، أنا مساعدك الذكى.\n'
    'أساعدك في استخدام التطبيق والعثور على الميزات ومعلومات صحية عامة، دون تشخيص.\n'
    'كيف أستطيع مساعدتك؟';

String chatOpeningMessageForLanguage(String languageCode) =>
    languageCode == 'ar'
        ? chatOpeningMessageArabic
        : chatOpeningMessageEnglish;
