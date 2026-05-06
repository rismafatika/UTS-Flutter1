import 'package:flutter/material.dart';

void main() {
  runApp(const ResepNusantaraApp());
}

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
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/login': (_) => const LoginPage(),
        '/beranda': (_) => const BerandaPage(),
      },
    );
  }
}

class Recipe {
  const Recipe({
    required this.name,
    required this.region,
    required this.description,
    required this.ingredients,
    required this.steps,
  });

  final String name;
  final String region;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
}

const List<Recipe> recipeData = [
  Recipe(
    name: 'Ayam Pop',
    region: 'Sumatera Barat',
    description: 'Ayam rebus khas Minang yang lembut dan gurih.',
    ingredients: [
      '1 ekor ayam kampung, potong 4',
      '5 siung bawang putih',
      '2 cm jahe',
      'Garam secukupnya',
      '800 ml air kelapa',
    ],
    steps: [
      'Lumuri ayam dengan garam dan bawang putih halus.',
      'Rebus ayam bersama jahe dan air kelapa hingga empuk.',
      'Angkat ayam lalu tiriskan.',
      'Goreng cepat 1-2 menit agar permukaan set.',
      'Sajikan dengan sambal khas ayam pop.',
    ],
  ),
  Recipe(
    name: 'Rawon',
    region: 'Jawa Timur',
    description: 'Sup daging berkuah hitam kaya rempah dan keluak.',
    ingredients: [
      '500 gr daging sapi',
      '4 buah keluak',
      '8 siung bawang merah',
      '5 siung bawang putih',
      '2 batang serai',
    ],
    steps: [
      'Rebus daging hingga setengah empuk.',
      'Haluskan bumbu lalu tumis sampai harum.',
      'Masukkan bumbu ke rebusan daging.',
      'Tambahkan keluak, serai, dan garam.',
      'Masak hingga daging empuk dan kuah pekat.',
    ],
  ),
  Recipe(
    name: 'Coto Makassar',
    region: 'Sulawesi Selatan',
    description: 'Soto daging dengan kuah kacang yang gurih pekat.',
    ingredients: [
      '500 gr daging sapi',
      '100 gr kacang tanah sangrai',
      '6 siung bawang putih',
      '1 ruas lengkuas',
      'Garam dan merica',
    ],
    steps: [
      'Rebus daging hingga empuk, sisihkan kuah.',
      'Haluskan kacang dan bumbu, lalu tumis.',
      'Campur tumisan bumbu ke kuah kaldu.',
      'Masukkan potongan daging.',
      'Masak hingga rasa menyatu lalu sajikan.',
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
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE07A2D), Color(0xFFF5A65B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resep Nusantara',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Jelajahi resep tradisional Indonesia dari dapurmu.',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  child: const Text('Masuk dan Mulai'),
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.mail_outline),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/beranda');
                },
                child: const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final searchController = TextEditingController();
  final List<Recipe> lastViewed = [];

  List<Recipe> get suggestion => recipeData.take(3).toList();

  List<Recipe> get searchResults {
    final q = searchController.text.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return recipeData.where((r) {
      return r.name.toLowerCase().contains(q) ||
          r.ingredients.any((i) => i.toLowerCase().contains(q));
    }).toList();
  }

  void openRecipe(Recipe recipe) {
    setState(() {
      lastViewed.removeWhere((e) => e.name == recipe.name);
      lastViewed.insert(0, recipe);
      if (lastViewed.length > 6) lastViewed.removeLast();
    });

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecipeDetailPage(recipe: recipe)),
    );
  }

  Widget recipeCard(Recipe recipe) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        onTap: () => openRecipe(recipe),
        leading: const CircleAvatar(child: Icon(Icons.restaurant_menu)),
        title: Text(recipe.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('${recipe.region} - ${recipe.description}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = searchResults;
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Cari resep, contoh: ayam pop',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          Text('Saran Resep', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final item in suggestion) recipeCard(item),
          const SizedBox(height: 12),
          Text('Resep Terakhir Dilihat', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          if (lastViewed.isEmpty)
            const Text('Belum ada resep yang dibuka.')
          else
            for (final item in lastViewed) recipeCard(item),
          const SizedBox(height: 12),
          Text('Hasil Pencarian', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          if (searchController.text.isEmpty)
            const Text('Ketik kata kunci untuk mulai mencari.')
          else if (results.isEmpty)
            const Text('Resep tidak ditemukan.')
          else
            for (final item in results) recipeCard(item),
        ],
      ),
    );
  }
}

class RecipeDetailPage extends StatelessWidget {
  const RecipeDetailPage({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            recipe.name,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(recipe.region),
          const SizedBox(height: 8),
          Text(recipe.description),
          const SizedBox(height: 20),
          Text('Bahan', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final ingredient in recipe.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('- $ingredient'),
            ),
          const SizedBox(height: 18),
          Text('Langkah Step by Step', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (var i = 0; i < recipe.steps.length; i++)
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(recipe.steps[i]),
              ),
            ),
        ],
      ),
    );
  }
}
