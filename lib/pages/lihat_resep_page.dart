import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';

class LihatResepPage extends StatelessWidget {
  const LihatResepPage({super.key, required this.recipe});

  final Recipe recipe;

  bool get isSaved => savedRecipes.value.any((item) => item.name == recipe.name);

  void toggleSaved(BuildContext context) {
    final recipes = List<Recipe>.from(savedRecipes.value);
    final index = recipes.indexWhere((item) => item.name == recipe.name);

    if (index >= 0) {
      recipes.removeAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Resep dihapus dari simpanan.')),
      );
    } else {
      recipes.add(recipe);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Resep berhasil disimpan.')),
      );
    }

    savedRecipes.value = recipes;
  }

  Future<void> openYoutube(BuildContext context) async {
    final url = Uri.parse(recipe.youtubeUrl);
    final opened = await launchUrl(url, mode: LaunchMode.externalApplication);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Link YouTube belum bisa dibuka.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              recipe.imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            recipe.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          Text(recipe.region, style: const TextStyle(color: Color(0xFFE07A2D))),
          const SizedBox(height: 8),
          Text(recipe.description, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 16),
          ValueListenableBuilder<List<Recipe>>(
            valueListenable: savedRecipes,
            builder: (context, _, __) {
              return FilledButton.icon(
                onPressed: () => toggleSaved(context),
                icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_add_outlined),
                label: Text(isSaved ? 'Hapus dari Simpanan' : 'Simpan Resep'),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Bahan',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          for (final ingredient in recipe.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, size: 18, color: Color(0xFFE07A2D)),
                  const SizedBox(width: 8),
                  Expanded(child: Text(ingredient)),
                ],
              ),
            ),
          const SizedBox(height: 18),
          Text(
            'Langkah-langkah',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < recipe.steps.length; i++)
            Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(recipe.steps[i]),
              ),
            ),
          const SizedBox(height: 18),
          Text(
            'Link YouTube',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => openYoutube(context),
            icon: const Icon(Icons.play_circle_outline),
            label: const Text('Buka di YouTube'),
          ),
          const SizedBox(height: 8),
          Text(
            recipe.youtubeUrl,
            style: const TextStyle(color: Color(0xFF1565C0)),
          ),
        ],
      ),
    );
  }
}
