import 'package:flutter/material.dart';

import '../models/recipe.dart';

final savedRecipes = ValueNotifier<List<Recipe>>(<Recipe>[]);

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
