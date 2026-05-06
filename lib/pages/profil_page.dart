import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: Color(0xFFFFE2C5),
                  child: Icon(Icons.person, size: 38, color: Color(0xFFE07A2D)),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Risma Fatika',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('Pecinta masakan Nusantara'),
                      SizedBox(height: 4),
                      Text('rismafatika217@gmail.com'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Ringkasan',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          ValueListenableBuilder<List<Recipe>>(
            valueListenable: savedRecipes,
            builder: (context, recipes, _) {
              return Row(
                children: [
                  Expanded(
                    child: ProfileStatCard(
                      title: 'Resep',
                      value: '${recipeData.length}',
                      icon: Icons.restaurant_menu,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ProfileStatCard(
                      title: 'Disimpan',
                      value: '${recipes.length}',
                      icon: Icons.bookmark,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          Text(
            'Informasi Akun',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          const ProfileInfoTile(
            icon: Icons.location_on_outlined,
            title: 'Lokasi',
            value: 'Indonesia',
          ),
          const ProfileInfoTile(
            icon: Icons.favorite_outline,
            title: 'Menu Favorit',
            value: 'Rendang, Soto Ayam, Nasi Goreng',
          ),
          const ProfileInfoTile(
            icon: Icons.schedule,
            title: 'Aktif',
            value: 'Siap memasak menu harian',
          ),
        ],
      ),
    );
  }
}

class ProfileStatCard extends StatelessWidget {
  const ProfileStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFE07A2D)),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(title),
        ],
      ),
    );
  }
}

class ProfileInfoTile extends StatelessWidget {
  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFE07A2D)),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
