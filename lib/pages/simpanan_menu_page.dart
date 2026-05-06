import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../widgets/empty_state_card.dart';

class SimpananMenuPage extends StatelessWidget {
  const SimpananMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simpanan Menu')),
      body: ValueListenableBuilder<List<Recipe>>(
        valueListenable: savedRecipes,
        builder: (context, recipes, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Menu Tersimpan',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Kumpulan menu yang kamu simpan dari halaman resep.',
                style: TextStyle(height: 1.5),
              ),
              const SizedBox(height: 18),
              if (recipes.isEmpty)
                const EmptyStateCard(
                  icon: Icons.bookmark_border,
                  title: 'Belum ada menu tersimpan',
                  message: 'Buka detail resep, lalu tekan tombol Simpan Resep.',
                )
              else
                for (final recipe in recipes)
                  MenuSavedTile(
                    key: ValueKey(recipe.name),
                    recipe: recipe,
                  ),
            ],
          );
        },
      ),
    );
  }
}

class MenuSavedTile extends StatelessWidget {
  const MenuSavedTile({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            recipe.imageUrl,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          recipe.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text('${recipe.region} - ${recipe.ingredients.length} bahan'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(
          context,
          '/lihat-resep',
          arguments: recipe,
        ),
      ),
    );
  }
}
