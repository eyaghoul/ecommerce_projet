import 'package:ecommerce_projet/firebase_options.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/barre_navigation.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/detailproduit.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/favori.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/home_page.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/page_user.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/panier.dart';
import 'package:ecommerce_projet/projet_e_commerce/provider/cart_provider.dart';
import 'package:ecommerce_projet/projet_e_commerce/services/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await FirebaseSeeder.seedIfEmpty(); // ← ajout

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
