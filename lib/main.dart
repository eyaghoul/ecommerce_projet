import 'package:ecommerce_projet/firebase_options.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/barre_navigation.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/detailproduit.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/favori.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/home_page.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/page_user.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/panier.dart';
import 'package:ecommerce_projet/projet_e_commerce/provider/cart_provider.dart';
import 'package:ecommerce_projet/projet_e_commerce/services/firebase_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation de Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  print("🔥 Firebase initialisé.");
  // Insertion automatique des produits si la base est vide
  await FirebaseSeeder.seedIfEmpty();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => PanierProvider())],
      child: const EcommerceApp(),
    ),
  );
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      routes: {
        '/detail': (context) => const ProduitDetailScreen(),
        '/home': (context) => const HomePage(),
        '/panier': (context) => const PanierPage(),
        '/favoris': (context) => const favoriPage(),
        '/mon_compte': (context) => const UserInfoPage(),
      },
      home: const BarreNavigationScreen(),
    );
  }
}
