import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/quote_provider.dart';
import '../widgets/quote_card.dart';
import '../theme.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final qp = context.watch<QuoteProvider>();
    final (bg, accent) = AppTheme.themedColorsFor(qp.currentKeyword);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: bg, begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: qp.favorites.isEmpty
            ? const Center(child: Text('No favorites yet'))
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
                itemCount: qp.favorites.length,
                itemBuilder: (_, i) {
                  final q = qp.favorites[i];
                  return QuoteCard(
                    quote: q,
                    accent: accent,
                    favoriteButton: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      color: accent,
                      onPressed: () => qp.removeFavorite(q),
                      tooltip: 'Remove',
                    ),
                  );
                },
              ),
      ),
    );
  }
}
