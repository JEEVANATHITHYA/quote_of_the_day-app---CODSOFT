import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  /// Public entry point: fetch >= targetCount quotes relevant to [keyword].
  static Future<List<Quote>> searchQuotes(String keyword, {int targetCount = 50}) async {
    final variants = _variantsFor(keyword);

    // 1) Try Quotable for each variant, aggregate & dedupe until we reach targetCount
    final Set<String> seen = {};
    final List<Quote> out = [];
    for (final v in variants) {
      final got = await _searchQuotable(v, limit: 150);
      for (final q in got) {
        final key = '${q.text}|||${q.author}';
        if (!seen.contains(key) && _isRelevant(q, variants)) {
          seen.add(key);
          out.add(q);
          if (out.length >= targetCount) return out.take(targetCount).toList();
        }
      }
    }

    // 2) Fallback: ZenQuotes (download once, fuzzy filter locally)
    if (out.length < targetCount) {
      final zen = await _fetchZenQuotes();
      for (final q in zen) {
        if (_isRelevant(q, variants)) {
          final key = '${q.text}|||${q.author}';
          if (!seen.contains(key)) {
            seen.add(key);
            out.add(q);
            if (out.length >= targetCount) break;
          }
        }
      }
    }

    // If we still have fewer than targetCount, just return what we found (or empty → UI shows NO QUOTES FOUND)
    return out.take(targetCount).toList();
  }

  /// Daily unique random
  static Future<Quote> dailyRandom() async {
    try {
      final res = await http.get(Uri.parse('https://api.quotable.io/random'));
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        return Quote.fromQuotable(body);
      }
    } catch (_) {}
    try {
      final res = await http.get(Uri.parse('https://zenquotes.io/api/random'));
      if (res.statusCode == 200) {
        final List list = jsonDecode(res.body);
        if (list.isNotEmpty) return Quote.fromZen(list.first);
      }
    } catch (_) {}
    return Quote(text: 'Make each day your masterpiece.', author: 'John Wooden');
  }

  // -------------------- INTERNALS --------------------

  static Future<List<Quote>> _searchQuotable(String query, {int limit = 150}) async {
    final List<Quote> out = [];
    int page = 1;
    while (true) {
      final uri = Uri.parse(
        'https://api.quotable.io/quotes?query=${Uri.encodeQueryComponent(query)}&page=$page&limit=$limit',
      );
      final res = await http.get(uri);
      if (res.statusCode != 200) break;
      final body = jsonDecode(res.body);
      final List results = body['results'] ?? [];
      if (results.isEmpty) break;
      out.addAll(results.map((e) => Quote.fromQuotable(e)));
      final int totalPages = body['totalPages'] ?? page;
      if (page >= totalPages) break;
      page++;
    }
    return out;
  }

  static Future<List<Quote>> _fetchZenQuotes() async {
    try {
      final res = await http.get(Uri.parse('https://zenquotes.io/api/quotes'));
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map<Quote>((e) => Quote.fromZen(e)).toList();
      }
    } catch (_) {}
    return const <Quote>[];
  }

  /// Build a robust set of variants: stemmed forms + synonyms.
  static List<String> _variantsFor(String keyword) {
    final k = _norm(keyword);
    final Set<String> v = {k};

    // naive stems
    if (k.endsWith('ness')) v.add(k.substring(0, k.length - 4));       // mindfulness -> mindful
    if (k.endsWith('ing'))  v.add(k.substring(0, k.length - 3));       // breathing -> breath
    if (k.endsWith('ed'))   v.add(k.substring(0, k.length - 2));
    if (k.endsWith('es'))   v.add(k.substring(0, k.length - 2));
    if (k.endsWith('s'))    v.add(k.substring(0, k.length - 1));

    // curated synonyms for popular topics
    const syn = <String, List<String>>{
      'mindfulness': ['mindful','meditation','awareness','presence','present moment','breathe','breathing','calm','stillness'],
      'meditation':  ['mindfulness','awareness','zen','vipassana','breath','breathe','stillness'],
      'love':        ['romance','affection','heart','relationship'],
      'nature':      ['forest','green','earth','mountain','river','ocean','sea','leaf','tree'],
      'medicine':    ['health','doctor','nurse','healing','wellness','therapy'],
      'motivation':  ['inspiration','success','discipline','grit','focus','ambition'],
      'success':     ['achievement','win','victory','accomplish'],
      'happiness':   ['joy','smile','cheer','contentment'],
      'wisdom':      ['philosophy','insight','truth','knowledge'],
      'study':       ['learning','education','books','reading'],
      'technology':  ['tech','coding','programming','software','computer','ai'],
      'money':       ['finance','wealth','invest','budget'],
      'friendship':  ['friend','friends','companionship','kindness'],
      'courage':     ['bravery','fearless','bold'],
      'resilience':  ['perseverance','persistence','grit','endure'],
      'freedom':     ['liberty','justice','rights'],
      'gratitude':   ['thankfulness','appreciation','blessing','blessed'],
      'calm':        ['tranquil','serene','stillness','peace'],
    };

    for (final entry in syn.entries) {
      if (k == entry.key) v.addAll(entry.value.map(_norm));
    }

    // explode multi-word synonyms into single words too
    final more = <String>{};
    for (final s in v) {
      if (s.contains(' ')) {
        more.addAll(s.split(RegExp(r'\s+')).map(_norm));
      }
    }
    v.addAll(more);

    // remove empties, ensure order is stable
    return v.where((e) => e.isNotEmpty).toList(growable: false);
  }

  /// Decide if a quote is relevant to ANY variant: checks text & author with fuzzy contains.
  static bool _isRelevant(Quote q, List<String> variants) {
    final t = _norm(q.text);
    final a = _norm(q.author);
    for (final v in variants) {
      if (t.contains(v) || a.contains(v)) return true;
      // try word boundary-ish contains (very light)
      final pattern = RegExp(r'(^|[^a-z])' + RegExp.escape(v) + r'([^a-z]|$)');
      if (pattern.hasMatch(t)) return true;
    }
    return false;
  }

  static String _norm(String s) {
    return s.toLowerCase().trim().replaceAll(RegExp(r'[\.\,\!\?\:\;\-\(\)\[\]\{\}\"\'`~]'), ' ');
  }
}
