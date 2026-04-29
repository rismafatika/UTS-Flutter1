import 'package:flutter/material.dart';

void main() {
  runApp(const ResepNusantaraApp());
}

class ResepNusantaraApp extends StatelessWidget {
  const ResepNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resep Nusantara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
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
    description: 'Ayam rebus khas Minang dengan rasa gurih ringan.',
    ingredients: [
      '1 ekor ayam kampung, potong 4',
      '5 siung bawang putih',
      '2 cm jahe',
      'Garam secukupnya',
      'Air kelapa 800 ml',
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
    description: 'Sup daging berkuah hitam dengan keluak.',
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
    description: 'Soto daging dengan kuah kacang rempah.',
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
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Resep Masakan\nNusantara',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Temukan resep autentik dari berbagai daerah Indonesia.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  child: const Text('Mulai'),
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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.pushReplacementNamed(context, '/beranda');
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
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _submit,
                child: const Text('Masuk'),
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
  final TextEditingController _searchController = TextEditingController();
  final List<Recipe> _lastViewed = [];

  List<Recipe> get _suggested => recipeData.take(3).toList();

  List<Recipe> get _searchResults {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return recipeData.where((r) {
      return r.name.toLowerCase().contains(q) ||
          r.ingredients.any((i) => i.toLowerCase().contains(q));
    }).toList();
  }

  void _openRecipe(Recipe recipe) {
    setState(() {
      _lastViewed.removeWhere((r) => r.name == recipe.name);
      _lastViewed.insert(0, recipe);
      if (_lastViewed.length > 5) _lastViewed.removeLast();
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailPage(recipe: recipe),
      ),
    );
  }

  Widget _recipeCard(Recipe recipe) {
    return Card(
      child: ListTile(
        title: Text(recipe.name),
        subtitle: Text('${recipe.region} • ${recipe.description}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _openRecipe(recipe),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _searchResults;

    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Cari resep, contoh: ayam pop',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Text('Saran Resep', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final recipe in _suggested) _recipeCard(recipe),
          const SizedBox(height: 16),
          Text(
            'Resep Terakhir Dilihat',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (_lastViewed.isEmpty)
            const Text('Belum ada resep yang dibuka.')
          else
            for (final recipe in _lastViewed) _recipeCard(recipe),
          const SizedBox(height: 16),
          Text(
            'Hasil Pencarian',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (_searchController.text.isEmpty)
            const Text('Ketik kata kunci untuk mulai mencari resep.')
          else if (results.isEmpty)
            const Text('Resep tidak ditemukan.')
          else
            for (final recipe in results) _recipeCard(recipe),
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
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(recipe.region, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 12),
          Text(recipe.description),
          const SizedBox(height: 20),
          Text('Bahan', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final item in recipe.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('• $item'),
            ),
          const SizedBox(height: 20),
          Text(
            'Langkah Step-by-Step',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < recipe.steps.length; i++)
            Card(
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
