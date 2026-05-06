import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ResepNusantaraApp());
}

final savedRecipes = ValueNotifier<List<Recipe>>(<Recipe>[]);

class ResepNusantaraApp extends StatelessWidget {
  const ResepNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFE07A2D);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resep Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFFFF8F3),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: Color(0xFFFFF8F3),
          foregroundColor: Color(0xFF23201E),
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/login': (_) => const LoginPage(),
        '/beranda': (_) => const BerandaPage(),
        '/simpan-resep': (_) => const SimpanResepPage(),
        '/simpanan-menu': (_) => const SimpananMenuPage(),
        '/profil': (_) => const ProfilPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/lihat-resep') {
          final recipe = settings.arguments as Recipe;
          return MaterialPageRoute(
            builder: (_) => LihatResepPage(recipe: recipe),
          );
        }
        return null;
      },
    );
  }
}

class Recipe {
  const Recipe({
    required this.name,
    required this.region,
    required this.description,
    required this.imageUrl,
    required this.youtubeUrl,
    required this.ingredients,
    required this.steps,
  });

  final String name;
  final String region;
  final String description;
  final String imageUrl;
  final String youtubeUrl;
  final List<String> ingredients;
  final List<String> steps;
}

const List<Recipe> recipeData = [
  Recipe(
    name: 'Rendang Daging',
    region: 'Sumatera Barat',
    description: 'Daging sapi dimasak lama dengan santan dan rempah.',
    imageUrl:
        'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=900&q=80',
    youtubeUrl: 'https://www.youtube.com/results?search_query=resep+rendang+daging',
    ingredients: [
      '500 gr daging sapi',
      '700 ml santan kental',
      '8 siung bawang merah',
      '5 siung bawang putih',
      '4 buah cabai merah besar',
      '2 batang serai, memarkan',
      '3 lembar daun jeruk',
      '2 lembar daun salam',
      'Garam dan gula secukupnya',
    ],
    steps: [
      'Haluskan bawang merah, bawang putih, cabai, dan garam.',
      'Tumis bumbu halus bersama serai, daun jeruk, dan daun salam.',
      'Masukkan daging, aduk sampai berubah warna.',
      'Tuang santan lalu masak dengan api kecil.',
      'Aduk sesekali sampai kuah menyusut dan bumbu meresap.',
      'Sajikan rendang saat daging empuk dan minyak mulai keluar.',
    ],
  ),
  Recipe(
    name: 'Soto Ayam',
    region: 'Jawa Tengah',
    description: 'Soto berkuah kuning dengan ayam suwir dan pelengkap segar.',
    imageUrl:
        'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?auto=format&fit=crop&w=900&q=80',
    youtubeUrl: 'https://www.youtube.com/results?search_query=resep+soto+ayam',
    ingredients: [
      '1/2 ekor ayam',
      '1,5 liter air',
      '6 siung bawang merah',
      '4 siung bawang putih',
      '2 cm kunyit',
      '2 batang serai',
      'Tauge, telur rebus, dan seledri',
      'Garam, gula, dan merica secukupnya',
    ],
    steps: [
      'Rebus ayam sampai matang, angkat lalu suwir dagingnya.',
      'Haluskan bawang merah, bawang putih, kunyit, garam, dan merica.',
      'Tumis bumbu halus bersama serai hingga harum.',
      'Masukkan bumbu ke air kaldu ayam.',
      'Tata ayam suwir, tauge, telur, dan seledri di mangkuk.',
      'Siram dengan kuah panas lalu sajikan.',
    ],
  ),
  Recipe(
    name: 'Nasi Goreng Kampung',
    region: 'Indonesia',
    description: 'Nasi goreng sederhana dengan rasa gurih pedas rumahan.',
    imageUrl:
        'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=900&q=80',
    youtubeUrl:
        'https://www.youtube.com/results?search_query=resep+nasi+goreng+kampung',
    ingredients: [
      '2 piring nasi putih dingin',
      '2 butir telur',
      '4 siung bawang merah',
      '2 siung bawang putih',
      '3 buah cabai rawit',
      '1 sdm kecap manis',
      'Garam dan kaldu bubuk secukupnya',
      'Irisan mentimun dan tomat',
    ],
    steps: [
      'Haluskan bawang merah, bawang putih, cabai, dan garam.',
      'Tumis bumbu sampai harum.',
      'Masukkan telur lalu orak-arik.',
      'Tambahkan nasi putih dan aduk rata.',
      'Beri kecap manis serta kaldu bubuk.',
      'Masak sampai nasi panas merata lalu sajikan dengan pelengkap.',
    ],
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  children: [
                    Image.network(
                      recipeData.first.imageUrl,
                      height: 280,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 280,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0x9E000000),
                            Color(0x1A000000),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 20,
                      right: 20,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Resep Nusantara',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Temukan inspirasi masakan Indonesia untuk menu harian.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Masak lebih mudah dari resep pilihan, lengkap dengan bahan, langkah, dan video referensi.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  icon: const Icon(Icons.login),
                  label: const Text('Ke Login'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.restaurant_menu, size: 64, color: Color(0xFFE07A2D)),
            const SizedBox(height: 18),
            Text(
              'Selamat Datang',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Masuk untuk melihat dan menyimpan resep favorit.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.mail_outline),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () => Navigator.pushReplacementNamed(context, '/beranda'),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Masuk'),
            ),
          ],
        ),
      ),
    );
  }
}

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

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.pushNamed(
          context,
          '/lihat-resep',
          arguments: recipe,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  recipe.imageUrl,
                  width: 82,
                  height: 82,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(recipe.region),
                    const SizedBox(height: 4),
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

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
            style: const TextStyle(
              color: Color(0xFF1565C0),
            ),
          ),
        ],
      ),
    );
  }
}

class SimpanResepPage extends StatelessWidget {
  const SimpanResepPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simpan Resep')),
      body: ValueListenableBuilder<List<Recipe>>(
        valueListenable: savedRecipes,
        builder: (context, recipes, _) {
          if (recipes.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Belum ada resep yang disimpan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Resep Favorit',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 10),
              for (final recipe in recipes) RecipeCard(recipe: recipe),
            ],
          );
        },
      ),
    );
  }
}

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

class EmptyStateCard extends StatelessWidget {
  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 46, color: const Color(0xFFE07A2D)),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(height: 1.4),
          ),
        ],
      ),
    );
  }
}
