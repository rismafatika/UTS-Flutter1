import 'package:flutter/material.dart';

import 'models/recipe.dart';
import 'pages/beranda_page.dart';
import 'pages/home_page.dart';
import 'pages/lihat_resep_page.dart';
import 'pages/login_page.dart';
import 'pages/profil_page.dart';
import 'pages/simpan_resep_page.dart';
import 'pages/simpanan_menu_page.dart';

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
