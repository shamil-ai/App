import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'site_content.dart';

/// Port of questions.js + all_questions_summary.json (42 intents) + auto_website_brain.js.
class ChatbotBrain {
  ChatbotBrain._();

  static List<_KnowledgeEntry>? _summaryIntents;

  static Future<void> ensureLoaded() async {
    if (_summaryIntents != null) return;
    try {
      final raw =
          await rootBundle.loadString('assets/data/all_questions_summary.json');
      final decoded = jsonDecode(raw) as List<dynamic>;
      _summaryIntents = decoded.map((item) {
        final m = item as Map<String, dynamic>;
        return _KnowledgeEntry(
          keywords: (m['keywords'] as List<dynamic>? ?? [])
              .map((e) => e.toString().toLowerCase())
              .toList(),
          questions: (m['sample_questions'] as List<dynamic>? ?? [])
              .map((e) => e.toString())
              .toList(),
          answer: (m['answer'] ?? '').toString(),
        );
      }).toList();
    } catch (_) {
      _summaryIntents = [];
    }
  }

  /// Exact 6 fallback entries from questions.js.
  static const List<_KnowledgeEntry> _baseQuestionsJs = [
    _KnowledgeEntry(
      keywords: ['admission', 'join', 'apply', 'അഡ്മിഷൻ', 'ചേരാൻ', 'അപേക്ഷ', 'സീറ്റ്'],
      questions: ['അഡ്മിഷൻ ഉണ്ടോ?', 'എങ്ങനെയാണ് അഡ്മിഷൻ എടുക്കുക?', 'How to get admission?'],
      answer:
          "മൻഹജുൽ ഹിദായയിൽ 2026-27 അധ്യയന വർഷത്തെ അഡ്മിഷൻ ആരംഭിച്ചിട്ടുണ്ട്. വെബ്സൈറ്റിലെ 'Admission Form' വഴി ഓൺലൈനായി അപേക്ഷിക്കാം. കൂടുതൽ വിവരങ്ങൾക്ക്: +91 98955 80156.",
    ),
    _KnowledgeEntry(
      keywords: [
        'documents', 'details', 'form', 'requirements', 'രേഖകൾ',
        'ആവശ്യമായ വിവരങ്ങൾ', 'photo', 'email', 'phone', 'dob',
      ],
      questions: ['അഡ്മിഷൻ ഫോമിൽ എന്തൊക്കെ വിവരങ്ങൾ വേണം?', 'എന്തൊക്കെ രേഖകൾ വേണം?'],
      answer:
          'അഡ്മിഷൻ ഫോമിൽ അപേക്ഷകന്റെ പൂർണ്ണ വിവരങ്ങൾ (പേര്, ജനനത്തീയതി, വിലാസം), രക്ഷിതാവിന്റെ വിവരങ്ങൾ, വാട്സ്ആപ്പ് നമ്പർ, ഈമെയിൽ ഐഡി, കൂടാതെ ഒരു പാസ്പോർട്ട് സൈസ് ഫോട്ടോയും അപ്ലോഡ് ചെയ്യേണ്ടതുണ്ട്.',
    ),
    _KnowledgeEntry(
      keywords: [
        'alif', 'fest', 'festival', 'അലിഫ്', 'ഫെസ്റ്റ്', 'കലോത്സവം',
        '2k26', 'results', 'റിസൾട്ട്',
      ],
      questions: ['എന്താണ് അലിഫ് ഫെസ്റ്റ്?', 'അലിഫ് ഫെസ്റ്റ് റിസൾട്ട് എങ്ങനെ കാണാം?'],
      answer:
          "മൻഹജുൽ ഹിദായയിലെ വിദ്യാർത്ഥികളുടെ കലാ-സാഹിത്യ കഴിവുകൾ വളർത്തുന്നതിനായി സംഘടിപ്പിക്കുന്ന കലോത്സവമാണ് 'അലിഫ് (Alif 2k26 - Manhaj Festival)'. ഫെസ്റ്റ് വിവരങ്ങളും റിസൾട്ടുകളും 'Manhaj Festival' മെനുവിൽ ലഭ്യമാണ്.",
    ),
    _KnowledgeEntry(
      keywords: [
        'course', 'study', 'language', 'കോഴ്സ്', 'പഠനം', 'ഭാഷ',
        'arabic', 'english', 'urdu', 'dawa', 'ദഅവ',
      ],
      questions: ['എന്തൊക്കെ കോഴ്സുകളാണ് ഉള്ളത്?', 'ഏതൊക്കെ ഭാഷകൾ പഠിപ്പിക്കുന്നുണ്ട്?'],
      answer:
          'ബുഖാരി ഇസ്ലാമിക് ദഅവ കോളേജുമായി അഫിലിയേറ്റ് ചെയ്ത മൻഹജുൽ ഹിദായയിൽ ഇസ്ലാമിക പഠനത്തോടൊപ്പം ഡിഗ്രി പഠനവും അറബിക്, ഇംഗ്ലീഷ്, ഉറുദു തുടങ്ങിയ ഭാഷാ പഠനങ്ങളും നൽകുന്നുണ്ട്.',
    ),
    _KnowledgeEntry(
      keywords: [
        'director', 'usthad', 'founder', 'ഉസ്താദ്', 'ഡയറക്ടർ',
        'അലി അബ്ദുന്നൂർ', 'ബുഖാരി', 'ali abdunoor',
      ],
      questions: ['സ്ഥാപനത്തിന്റെ ഡയറക്ടർ ആരാണ്?', 'ഉസ്താദിന്റെ പേരെന്താണ്?'],
      answer:
          'പ്രമുഖ പണ്ഡിതനും പ്രഭാഷകനുമായ ഉസ്താദ് അലി അബ്ദുന്നൂർ ബുഖാരി പൂക്കോട്ടൂർ (Usthad Ali Abdunoor Bukhari Pookkottur) ആണ് മൻഹജുൽ ഹിദായയുടെ ഡയറക്ടർ.',
    ),
    _KnowledgeEntry(
      keywords: [
        'location', 'place', 'address', 'contact', 'phone', 'number',
        'എവിടെയാണ്', 'സ്ഥലം', 'നമ്പർ', 'kondotty', 'nediyiruppu', 'നെടിയിരുപ്പ്', 'കൊണ്ടോട്ടി',
      ],
      questions: ['മൻഹജുൽ ഹിദായ എവിടെയാണ്?', 'ഫോൺ നമ്പർ തരുമോ?'],
      answer:
          'മലപ്പുറം ജില്ലയിലെ കൊണ്ടോട്ടിക്ക് സമീപം സെന്റർ നെടിയിരുപ്പിലാണ് (Centre Nediyiruppu, Kondotty - 673638) മൻഹജുൽ ഹിദായ സ്ഥിതി ചെയ്യുന്നത്. ഫോൺ: +91 98955 80156, ഇമെയിൽ: manhajulhidayacm@gmail.com.',
    ),
  ];

  /// Mirrors scrapeLiveWebsiteContent() in auto_website_brain.js.
  static List<_KnowledgeEntry> _liveDatabase() {
    final directorPreview = SiteContent.directorBio.length > 150
        ? '${SiteContent.directorBio.substring(0, 150)}...'
        : SiteContent.directorBio;
    final cleanAddr = SiteContent.footerAddress.replaceAll('\n', ', ');
    return [
      const _KnowledgeEntry(
        keywords: [
          'alumni', 'alumi', 'students', 'institutions', 'years',
          'കുട്ടികൾ', 'വർഷം', 'പാരമ്പര്യം', 'അലൂംനി', 'എണ്ണം', 'കണക്കുകൾ',
        ],
        questions: [],
        answer:
            'മൻഹജുൽ ഹിദായയിൽ നിലവിൽ 100+ അലൂംനികളും (Alumni), 50+ വിദ്യാർത്ഥികളും (Students), 2+ സ്ഥാപനങ്ങളും, 14+ വർഷത്തെ പ്രവർത്തന പാരമ്പര്യവുമുണ്ട്.',
      ),
      const _KnowledgeEntry(
        keywords: ['news', 'admission', 'അഡ്മിഷൻ', 'വാർത്തകൾ', 'തിയ്യതി', 'അപേക്ഷ'],
        questions: [],
        answer:
            'ഏറ്റവും പുതിയ അഡ്മിഷൻ വിവരങ്ങൾ: ${SiteContent.newsTitle}: ${SiteContent.newsDesc}. ഓൺലൈൻ വഴി അപേക്ഷിക്കാം.',
      ),
      _KnowledgeEntry(
        keywords: [
          'director', 'usthad', 'ali abdunoor', 'ഡയറക്ടർ', 'ഉസ്താദ്',
          'അലി അബ്ദുന്നൂർ', 'മേധാവി',
        ],
        questions: const [],
        answer:
            'മൻഹജുൽ ഹിദായയുടെ ഡയറക്ടർ ${SiteContent.directorName} ആണ്. $directorPreview',
      ),
      _KnowledgeEntry(
        keywords: [
          'location', 'address', 'phone', 'സ്ഥലം', 'വിലാസം', 'ഫോൺ',
          'എവിടെയാണ്', 'നമ്പർ', 'contact',
        ],
        questions: const [],
        answer:
            'വിലാസം: $cleanAddr. ഫോൺ നമ്പർ: ${SiteContent.footerPhoneDisplay}.',
      ),
    ];
  }

  static double _fuzzySimilarity(String s1, String s2) {
    if (s1.isEmpty || s2.isEmpty) return 0;
    final a = s1.toLowerCase();
    final b = s2.toLowerCase();
    if (a == b) return 1.0;

    final longer = a.length > b.length ? a : b;
    final shorter = a.length > b.length ? b : a;
    final costs = List<int>.filled(shorter.length + 1, 0);

    for (var i = 0; i <= longer.length; i++) {
      var lastValue = i;
      for (var j = 0; j <= shorter.length; j++) {
        if (i == 0) {
          costs[j] = j;
        } else if (j > 0) {
          var newValue = costs[j - 1];
          if (longer[i - 1] != shorter[j - 1]) {
            newValue = math.min(math.min(newValue, lastValue), costs[j]) + 1;
          }
          costs[j - 1] = lastValue;
          lastValue = newValue;
        }
      }
      if (i > 0) costs[shorter.length] = lastValue;
    }
    return (longer.length - costs[shorter.length]) / longer.length;
  }

  /// Exact port of window.askSmartWebsiteBrain(userQuery) in auto_website_brain.js.
  static Future<String> ask(String userQuery) async {
    await ensureLoaded();
    final q = userQuery.toLowerCase().trim();

    const greetings = [
      'hi', 'hello', 'hey', 'ഹലോ', 'ഹായ്', 'സലാം', 'assalamu alaikum',
    ];
    if (greetings.any((g) => q.contains(g))) {
      return 'വഅലൈക്കുമുസ്സലാം! മൻഹജുൽ ഹിദായയുടെ എഐ അസിസ്റ്റന്റിലേക്ക് സ്വാഗതം. നിങ്ങൾക്ക് എന്താണ് അറിയേണ്ടത്?';
    }

    final queryWords = q
        .split(RegExp(r'[\s,?.!]+'))
        .where((w) => w.length > 1)
        .toList();

    String? bestAnswer;
    var highestScore = 0;

    // Priority 1: Live scraped page knowledge
    for (final entry in _liveDatabase()) {
      var score = 0;
      for (final qw in queryWords) {
        for (final kw in entry.keywords) {
          if (qw == kw) {
            score += 60;
          } else if (_fuzzySimilarity(qw, kw) >= 0.70) {
            score += 40;
          }
        }
      }
      if (score > highestScore) {
        highestScore = score;
        bestAnswer = entry.answer;
      }
    }

    if (bestAnswer != null && highestScore >= 35) {
      return bestAnswer;
    }

    // Priority 2: Condensed 42 intents (loaded by generate_questions.js) + questions.js
    final bank = <_KnowledgeEntry>[
      ...?_summaryIntents,
      ..._baseQuestionsJs,
    ];

    for (final item in bank) {
      var itemScore = 0;
      for (final qText in item.questions) {
        final cleanQ = qText.toLowerCase();
        for (final qw in queryWords) {
          if (cleanQ.contains(qw)) itemScore += 25;
          for (final sqw in cleanQ.split(RegExp(r'\s+'))) {
            if (_fuzzySimilarity(qw, sqw) >= 0.75) itemScore += 20;
          }
        }
      }

      for (final kw in item.keywords) {
        for (final qw in queryWords) {
          if (_fuzzySimilarity(qw, kw.toLowerCase()) >= 0.75) {
            itemScore += 25;
          }
        }
      }

      if (itemScore > highestScore) {
        highestScore = itemScore;
        bestAnswer = item.answer;
      }
    }

    if (bestAnswer != null && highestScore >= 25) {
      return bestAnswer;
    }

    return 'ക്ഷമിക്കണം, ഈ ചോദ്യത്തിനുള്ള കൃത്യമായ മറുപടി കണ്ടെത്താനായില്ല. അഡ്മിഷൻ, കോഴ്സുകൾ, അലിഫ് ഫെസ്റ്റ് എന്നിവയെക്കുറിച്ച് ചോദിച്ചുനോക്കൂ, അല്ലെങ്കിൽ ഞങ്ങളുടെ ഓഫീസുമായി ബന്ധപ്പെടുക: +91 98955 80156';
  }
}

class _KnowledgeEntry {
  final List<String> keywords;
  final List<String> questions;
  final String answer;

  const _KnowledgeEntry({
    required this.keywords,
    required this.questions,
    required this.answer,
  });
}
