import 'app_knowledge.dart';

String normalizeForMatching(String input) {
  final normalized = StringBuffer();
  for (final rune in input.toLowerCase().runes) {
    if ((rune >= 0x064B && rune <= 0x065F) || rune == 0x0670 || rune == 0x0640) {
      continue;
    }

    var value = rune;
    if (value == 0x0623 || value == 0x0625 || value == 0x0622 || value == 0x0671) {
      value = 0x0627;
    } else if (value == 0x0649) {
      value = 0x064A;
    } else if (value == 0x0629) {
      value = 0x0647;
    } else if (value >= 0x0660 && value <= 0x0669) {
      value = value - 0x0660 + 0x30;
    } else if (value >= 0x06F0 && value <= 0x06F9) {
      value = value - 0x06F0 + 0x30;
    }

    if (value == 0x27 || value == 0x2019) continue;
    if (_isLatinOrArabicLetter(value) || (value >= 0x30 && value <= 0x39)) {
      normalized.writeCharCode(value);
    } else {
      normalized.write(' ');
    }
  }
  return normalized.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

bool _isLatinOrArabicLetter(int rune) {
  return (rune >= 0x41 && rune <= 0x5A) ||
      (rune >= 0x61 && rune <= 0x7A) ||
      (rune >= 0x00C0 && rune <= 0x024F) ||
      (rune >= 0x0620 && rune <= 0x063F) ||
      (rune >= 0x0641 && rune <= 0x064A) ||
      (rune >= 0x066E && rune <= 0x066F) ||
      (rune >= 0x0671 && rune <= 0x06D3) ||
      rune == 0x06D5 ||
      (rune >= 0x06EE && rune <= 0x06EF) ||
      (rune >= 0x06FA && rune <= 0x06FC) ||
      rune == 0x06FF ||
      (rune >= 0x0750 && rune <= 0x077F) ||
      (rune >= 0x08A0 && rune <= 0x08B4) ||
      (rune >= 0x08B6 && rune <= 0x08C7);
}

class CardMatch {
  final AppKnowledgeCard card;
  final int score;

  const CardMatch(this.card, this.score);
}

class AppKnowledgeRouter {
  static final Expando<List<List<String>>> _keywordCache =
      Expando<List<List<String>>>('normalized knowledge keywords');

  const AppKnowledgeRouter({
    this.cards = appKnowledgeCards,
    this.maxCards = 2,
    this.maxChars = 900,
  });

  final List<AppKnowledgeCard> cards;
  final int maxCards;
  final int maxChars;

  List<List<String>> get _normalizedKeywords {
    final cached = _keywordCache[this];
    if (cached != null) return cached;
    final normalized = cards
        .map((card) => card.keywords.map(normalizeForMatching).toList())
        .toList();
    _keywordCache[this] = normalized;
    return normalized;
  }

  List<CardMatch> match(String message) {
    final normalized = normalizeForMatching(message);
    if (normalized.isEmpty) return const [];
    final tokens = normalized.split(' ');
    final matches = <CardMatch>[];

    for (var cardIndex = 0; cardIndex < cards.length; cardIndex++) {
      var score = 0;
      final keywords = _normalizedKeywords[cardIndex];
      for (final keyword in keywords) {
        if (keyword.isEmpty) continue;
        final keywordWords = keyword.split(' ');
        if (_keywordMatches(keywordWords, tokens)) {
          score += keywordWords.length;
        }
      }
      if (score > 0) matches.add(CardMatch(cards[cardIndex], score));
    }

    matches.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      return cards.indexOf(a.card).compareTo(cards.indexOf(b.card));
    });
    return matches;
  }

  List<AppKnowledgeCard> select(
    String message, {
    List<String> previousCardIds = const [],
    String languageCode = 'en',
  }) {
    final eligible = match(message);
    if (eligible.isNotEmpty) {
      return _withinBudget(
        eligible.map((result) => result.card),
        languageCode,
      );
    }

    final normalized = normalizeForMatching(message);
    final tokens = normalized.isEmpty ? <String>[] : normalized.split(' ');
    if (previousCardIds.isEmpty || tokens.length > 7 || !_hasFollowUpMarker(tokens)) {
      return const [];
    }

    final previous = <AppKnowledgeCard>[];
    for (final id in previousCardIds) {
      for (final card in cards) {
        if (card.id == id && !previous.any((item) => item.id == id)) {
          previous.add(card);
          break;
        }
      }
    }
    return _withinBudget(previous, languageCode);
  }

  List<AppKnowledgeCard> _withinBudget(
    Iterable<AppKnowledgeCard> candidates,
    String languageCode,
  ) {
    if (maxCards <= 0) return const [];
    final selected = <AppKnowledgeCard>[];
    var totalLength = 0;
    for (final card in candidates) {
      if (selected.length >= maxCards) break;
      final length = resolveCardText(card.text, languageCode).length;
      if (selected.isNotEmpty && totalLength + length > maxChars) continue;
      selected.add(card);
      totalLength += length;
    }
    return selected;
  }

  bool _keywordMatches(List<String> words, List<String> messageTokens) {
    if (words.length > 1) {
      if (messageTokens.length < words.length) return false;
      for (var start = 0; start <= messageTokens.length - words.length; start++) {
        var found = true;
        for (var offset = 0; offset < words.length; offset++) {
          final keywordWord = words[offset];
          final token = messageTokens[start + offset];
          final matches = offset == 0 && _isArabicWord(keywordWord)
              ? _arabicTokenMatches(
                  token,
                  keywordWord,
                  allowSuffix: false,
                  allowShortWordAffixes: true,
                )
              : offset == words.length - 1 && _isArabicWord(keywordWord)
                  ? _arabicTokenMatches(
                      token,
                      keywordWord,
                      allowPrefix: false,
                      allowShortWordAffixes: true,
                    )
                  : token == keywordWord;
          if (!matches) {
            found = false;
            break;
          }
        }
        if (found) return true;
      }
      return false;
    }

    final word = words.single;
    if (_isArabicWord(word)) {
      return messageTokens.any((token) => _arabicTokenMatches(token, word));
    }
    return messageTokens.any((token) =>
        token == word || (word.length >= 5 && token.startsWith(word)));
  }

  bool _arabicTokenMatches(
    String token,
    String word, {
    bool allowPrefix = true,
    bool allowSuffix = true,
    bool allowShortWordAffixes = false,
  }) {
    if (token == word) return true;
    if (word.runes.length < 4 && !allowShortWordAffixes) return false;
    final tokenRunes = token.runes.toList();
    final wordRunes = word.runes.toList();
    for (var prefixLength = 0; prefixLength <= (allowPrefix ? 3 : 0); prefixLength++) {
      for (var suffixLength = 0; suffixLength <= (allowSuffix ? 2 : 0); suffixLength++) {
        if (tokenRunes.length != prefixLength + wordRunes.length + suffixLength) continue;
        var equal = true;
        for (var index = 0; index < wordRunes.length; index++) {
          if (tokenRunes[prefixLength + index] != wordRunes[index]) {
            equal = false;
            break;
          }
        }
        if (equal) return true;
      }
    }
    return false;
  }

  bool _hasFollowUpMarker(List<String> tokens) {
    const singleMarkers = {
      'it', 'that', 'this', 'there', 'then', 'also', 'again', 'more', 'where', 'how',
      'ده', 'دي', 'دا', 'كده', 'طيب', 'وبعدين', 'فين', 'ازاي', 'كيف', 'وين', 'ايضا', 'تاني',
    };
    for (final token in tokens) {
      if (singleMarkers.contains(token)) return true;
    }
    for (var index = 0; index + 1 < tokens.length; index++) {
      if ((tokens[index] == 'what' && tokens[index + 1] == 'about') ||
          (tokens[index] == 'how' && tokens[index + 1] == 'about')) {
        return true;
      }
    }
    return false;
  }
}

bool _isArabicWord(String word) => word.runes.any((rune) => rune >= 0x0600 && rune <= 0x08FF);
