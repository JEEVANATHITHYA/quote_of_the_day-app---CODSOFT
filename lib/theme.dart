import 'package:flutter/material.dart';

/// Data-driven theme buckets: each bucket has many synonyms.
/// The first match wins; if nothing matches we fall back to the default.
class AppTheme {
  static ThemeData baseTheme = ThemeData(
    colorSchemeSeed: Colors.purple,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFFAF5FF),
    useMaterial3: true,
  );

  /// A bucket of theming: keywords, background gradient, accent color.
  static final List<_ThemeBucket> _buckets = [
    _ThemeBucket(
      name: 'love/romance',
      keywords: {
        'love','romance','heart','valentine','affection','relationship','wedding','marriage',
        'girlfriend','boyfriend','husband','wife','crush','kiss','pink','rose','sweetheart',
        'dating','proposal','anniversary'
      },
      bg: const [Color(0xFFFFDEE9), Color(0xFFFED6E3)],
      accent: const Color(0xFFE91E63),
    ),
    _ThemeBucket(
      name: 'nature/earth',
      keywords: {
        'nature','green','forest','tree','leaf','mountain','river','ocean','sea','lake','earth',
        'wild','jungle','garden','flower','spring','summer','rain','sun','sunrise','sunset',
        'environment','eco','sustainability','planet'
      },
      bg: const [Color(0xFFE9F5EC), Color(0xFFC9E4CA)],
      accent: const Color(0xFF2E7D32),
    ),
    _ThemeBucket(
      name: 'medicine/health',
      keywords: {
        'medicine','medical','doctor','nurse','clinic','hospital','health','wellness','fitness',
        'workout','exercise','diet','nutrition','therapy','mental health','psychology','nursing',
        'pharmacy','dentist','covid','vaccine','first aid','anatomy'
      },
      bg: const [Color(0xFFE6F2FF), Color(0xFFD8EAFE)],
      accent: const Color(0xFF1565C0),
    ),
    _ThemeBucket(
      name: 'motivation/success',
      keywords: {
        'motivation','success','achievement','goal','goals','ambition','work','career','job',
        'productivity','discipline','grit','consistency','focus','hustle','win','victory',
        'attitude','entrepreneur','startup','business'
      },
      bg: const [Color(0xFFFFF7E0), Color(0xFFFFE7A1)],
      accent: const Color(0xFFEF6C00),
    ),
    _ThemeBucket(
      name: 'life/wisdom/philosophy',
      keywords: {
        'life','living','wisdom','philosophy','mindset','meaning','purpose','truth','knowledge',
        'logic','reason','insight','experience','journey','lesson','reflection','introspection',
        'ethics','virtue','soul'
      },
      bg: const [Color(0xFFF5F9FF), Color(0xFFE6EEFF)],
      accent: const Color(0xFF3949AB),
    ),
    _ThemeBucket(
      name: 'friendship/happiness/joy',
      keywords: {
        'friend','friendship','bestie','buddy','happiness','happy','joy','smile','cheer','laughter',
        'gratitude','thanks','appreciation','celebration','party','fun'
      },
      bg: const [Color(0xFFE8F8FF), Color(0xFFD1F0FF)],
      accent: const Color(0xFF0277BD),
    ),
    _ThemeBucket(
      name: 'education/learning/study',
      keywords: {
        'education','learning','study','student','teacher','school','college','university',
        'books','reading','read','knowledge','exam','homework','science fair','classroom','degree'
      },
      bg: const [Color(0xFFEFF7FF), Color(0xFFDDEBFF)],
      accent: const Color(0xFF1565C0),
    ),
    _ThemeBucket(
      name: 'technology/coding/ai',
      keywords: {
        'technology','tech','coding','programming','developer','engineer','software','computer',
        'ai','artificial intelligence','ml','machine learning','data','cloud','server','hardware',
        'robot','automation','cyber','security','hacking'
      },
      bg: const [Color(0xFFF1F2F6), Color(0xFFE3E6F3)],
      accent: const Color(0xFF455A64),
    ),
    _ThemeBucket(
      name: 'art/music/creativity',
      keywords: {
        'art','artist','painting','drawing','design','creativity','creative','music','song','sing',
        'guitar','piano','dance','theatre','film','cinema','photography','poetry','write','writing'
      },
      bg: const [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
      accent: const Color(0xFFFB8C00),
    ),
    _ThemeBucket(
      name: 'sports/fitness/competition',
      keywords: {
        'sport','sports','football','soccer','cricket','basketball','tennis','badminton','run',
        'marathon','gym','yoga','athlete','competition','training','practice','coach','team'
      },
      bg: const [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
      accent: const Color(0xFF1B5E20),
    ),
    _ThemeBucket(
      name: 'travel/adventure',
      keywords: {
        'travel','trip','journey','adventure','wander','wanderlust','vacation','holiday','tour',
        'explore','exploration','hike','camp','road trip','backpack','map','destination','airport'
      },
      bg: const [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
      accent: const Color(0xFF0D47A1),
    ),
    _ThemeBucket(
      name: 'finance/money/wealth',
      keywords: {
        'finance','money','wealth','rich','invest','investing','investment','stocks','trading',
        'crypto','bitcoin','economy','budget','save','saving','frugal','profit','loss','income'
      },
      bg: const [Color(0xFFF1FFF3), Color(0xFFCCFFDA)],
      accent: const Color(0xFF2E7D32),
    ),
    _ThemeBucket(
      name: 'spirituality/faith/peace',
      keywords: {
        'spiritual','spirituality','faith','religion','god','prayer','peace','meditation',
        'mindfulness','yoga nidra','soul','karma','zen','buddhism','christian','islam','hindu',
        'sikh','tao','church','temple','mosque'
      },
      bg: const [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
      accent: const Color(0xFF6A1B9A),
    ),
    _ThemeBucket(
      name: 'leadership/management',
      keywords: {
        'leader','leadership','manage','management','teamwork','influence','vision','strategy',
        'communication','decision','delegate','empower','culture','organization','mentor','coach'
      },
      bg: const [Color(0xFFE3F9F9), Color(0xFFC5F1F3)],
      accent: const Color(0xFF00838F),
    ),
    _ThemeBucket(
      name: 'family/parenting/children',
      keywords: {
        'family','parents','parenting','mother','father','mom','dad','child','children','kids',
        'baby','home','house','homecoming','guardian','grandparent','brother','sister','siblings'
      },
      bg: const [Color(0xFFFFF0F2), Color(0xFFFFE0E6)],
      accent: const Color(0xFFC62828),
    ),
    _ThemeBucket(
      name: 'time/patience/productivity',
      keywords: {
        'time','patience','schedule','deadline','calendar','routine','habit','habits','plan',
        'planning','organize','organization','focus','concentration','clock'
      },
      bg: const [Color(0xFFEFF3FF), Color(0xFFD9E2FF)],
      accent: const Color(0xFF3949AB),
    ),
    _ThemeBucket(
      name: 'courage/bravery/risk',
      keywords: {
        'courage','brave','bravery','risk','risks','fearless','dare','bold','audacity','valour',
        'valor','hero','heroic','stand','fight'
      },
      bg: const [Color(0xFFFFEBEE), Color(0xFFFFCDD2)],
      accent: const Color(0xFFD32F2F),
    ),
    _ThemeBucket(
      name: 'resilience/discipline/perseverance',
      keywords: {
        'resilience','resilient','discipline','perseverance','persevere','persistence','grit',
        'bounce back','endure','endurance','consistency','habit','tenacity'
      },
      bg: const [Color(0xFFE8F5E9), Color(0xFFD0F2D0)],
      accent: const Color(0xFF2E7D32),
    ),
    _ThemeBucket(
      name: 'kindness/compassion/charity',
      keywords: {
        'kind','kindness','compassion','charity','help','service','serve','volunteer','care',
        'empathy','humanity','altruism','generous','give','giving','donate'
      },
      bg: const [Color(0xFFF1FCFF), Color(0xFFD9F6FF)],
      accent: const Color(0xFF0097A7),
    ),
    _ThemeBucket(
      name: 'freedom/justice/human rights',
      keywords: {
        'freedom','liberty','justice','equality','rights','human rights','courage to speak',
        'democracy','law','lawyer','court','fairness','civic','civil'
      },
      bg: const [Color(0xFFFFF8E1), Color(0xFFFFECB3)],
      accent: const Color(0xFFF57F17),
    ),
    _ThemeBucket(
      name: 'gratitude/thankfulness',
      keywords: {
        'gratitude','grateful','thankful','appreciate','appreciation','blessed','blessing',
        'count your blessings','thanks'
      },
      bg: const [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
      accent: const Color(0xFFEF6C00),
    ),
    _ThemeBucket(
      name: 'mindfulness/meditation/calm',
      keywords: {
        'mindfulness','meditation','calm','calmness','breathe','breath','breathing','serene',
        'serenity','stillness','present','now'
      },
      bg: const [Color(0xFFE3F2FD), Color(0xFFE0F7FA)],
      accent: const Color(0xFF0277BD),
    ),
    _ThemeBucket(
      name: 'science/space/innovation',
      keywords: {
        'science','scientist','space','astronomy','nasa','stars','galaxy','universe','atom',
        'physics','chemistry','biology','innovation','invent','invention','research','lab'
      },
      bg: const [Color(0xFFEEF2FF), Color(0xFFE1E9FF)],
      accent: const Color(0xFF283593),
    ),
    _ThemeBucket(
      name: 'weather/seasons',
      keywords: {
        'weather','winter','snow','cold','autumn','fall','spring','summer','storm','lightning',
        'rainbow','breeze','wind'
      },
      bg: const [Color(0xFFF0F4FF), Color(0xFFE6FAFF)],
      accent: const Color(0xFF00ACC1),
    ),
    _ThemeBucket(
      name: 'food/cooking/kitchen',
      keywords: {
        'food','cook','cooking','chef','kitchen','recipe','bake','baking','eat','eating','meal',
        'breakfast','lunch','dinner','coffee','tea','chocolate','pizza'
      },
      bg: const [Color(0xFFFFF7F0), Color(0xFFFFE0CC)],
      accent: const Color(0xFFD84315),
    ),
    _ThemeBucket(
      name: 'humor/fun/laughter',
      keywords: {
        'humor','funny','joke','laugh','laughter','comic','comedy','pun','meme','sarcasm'
      },
      bg: const [Color(0xFFFFF9C4), Color(0xFFFFF59D)],
      accent: const Color(0xFFF9A825),
    ),
    _ThemeBucket(
      name: 'books/writing/poetry',
      keywords: {
        'book','books','novel','author','writer','writing','poet','poetry','literature','library',
        'quote','quotation'
      },
      bg: const [Color(0xFFF7F5F2), Color(0xFFECE6DE)],
      accent: const Color(0xFF6D4C41),
    ),
    _ThemeBucket(
      name: 'dreams/hope/change/growth',
      keywords: {
        'dream','dreams','hope','change','growth','evolve','transform','transformation','future',
        'vision','aspire','aspiration','improve','improvement'
      },
      bg: const [Color(0xFFE8F5FF), Color(0xFFD6EFFF)],
      accent: const Color(0xFF1976D2),
    ),
    _ThemeBucket(
      name: 'failure/mistakes/learning',
      keywords: {
        'failure','fail','mistake','mistakes','learn','learning from failure','setback','loss',
        'defeat','retry','try again','resilience'
      },
      bg: const [Color(0xFFFFEBEE), Color(0xFFFFCDD2)],
      accent: const Color(0xFFC62828),
    ),
  ];

  /// Returns (gradient, accent) for a given free-text keyword.
  static (List<Color> bg, Color accent) themedColorsFor(String keyword) {
    final k = keyword.toLowerCase().trim();
    for (final bucket in _buckets) {
      if (bucket.matches(k)) return (bucket.bg, bucket.accent);
    }
    // default pleasant purple
    return ([const Color(0xFFF6EBFF), const Color(0xFFEBD4FF)], const Color(0xFF7B1FA2));
  }
}

class _ThemeBucket {
  final String name;
  final Set<String> keywords;
  final List<Color> bg;
  final Color accent;

  _ThemeBucket({
    required this.name,
    required this.keywords,
    required this.bg,
    required this.accent,
  });

  bool matches(String k) {
    for (final word in keywords) {
      if (k.contains(word)) return true;
    }
    return false;
  }
}
