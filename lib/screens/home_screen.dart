import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../state/quote_provider.dart';
import '../theme.dart';
import '../widgets/quote_card.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _search = TextEditingController();
  String _greeting = 'Welcome';
  String _name = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString('name') ?? '';
    setState(() {
      final hour = DateTime.now().hour;
      if (hour < 12) {
        _greeting = 'Good morning';
      } else if (hour < 17) {
        _greeting = 'Good afternoon';
      } else {
        _greeting = 'Good evening';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final qp = context.watch<QuoteProvider>();
    final (bg, accent) = AppTheme.themedColorsFor(qp.currentKeyword);
    return Scaffold(
      appBar: AppBar(
        title: Text('$_greeting${_name.isNotEmpty ? ', $_name' : ''}'),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            icon: const Icon(Icons.favorite_rounded),
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FavoritesScreen()));
            },
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: bg, begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Column(
          children: [
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                onSubmitted: (k) => qp.search(k),
                decoration: InputDecoration(
                  hintText: 'Search any keyword (e.g., love, nature, medicine)',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white.withOpacity(.92),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _search.clear();
                      FocusScope.of(context).unfocus();
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Daily random
            if (qp.daily != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: QuoteCard(
                  quote: qp.daily!,
                  accent: accent,
                  trailing: IconButton(
                    icon: const Icon(Icons.refresh),
                    color: accent,
                    tooltip: 'New daily random',
                    onPressed: () => qp.loadDaily(),
                  ),
                ),
              ),
            const SizedBox(height: 6),

            Expanded(
              child: qp.loading
                  ? const Center(child: CircularProgressIndicator())
                  : qp.results.isEmpty && qp.currentKeyword.isNotEmpty
                      ? const Center(
                          child: Text(
                            'NO QUOTES FOUND FOR THIS KEYWORD',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 6, 16, 22),
                          itemCount: qp.results.length,
                          itemBuilder: (_, i) {
                            final q = qp.results[i];
                            return QuoteCard(
                              quote: q,
                              accent: accent,
                              favoriteButton: IconButton(
                                icon: const Icon(Icons.favorite_border),
                                color: accent,
                                onPressed: () => qp.addFavorite(q),
                                tooltip: 'Add to favorites',
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: accent,
        onPressed: () {
          final k = _search.text.trim();
          if (k.isNotEmpty) qp.search(k);
        },
        icon: const Icon(Icons.search_rounded),
        label: const Text('Search'),
      ),
    );
  }
}
