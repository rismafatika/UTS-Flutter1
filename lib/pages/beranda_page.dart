import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../widgets/recipe_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            tooltip: 'Simpanan Menu',
            onPressed: () => Navigator.pushNamed(context, '/simpanan-menu'),
            icon: const Icon(Icons.bookmark_outline),
          ),
          IconButton(
            tooltip: 'Profil',
            onPressed: () => Navigator.pushNamed(context, '/profil'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              recipeData[1].imageUrl,
              height: 190,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/simpan-resep'),
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: const Text('Simpan Resep'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/profil'),
                  icon: const Icon(Icons.person_outline),
                  label: const Text('Profil'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Pilihan Resep Hari Ini',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          for (final recipe in recipeData) RecipeCard(recipe: recipe),
        ],
      ),
    );
  }
}
