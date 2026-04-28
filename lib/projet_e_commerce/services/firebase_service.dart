import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_projet/projet_e_commerce/data/list_produits.dart';

class FirebaseSeeder {
  static final CollectionReference _produitsRef = FirebaseFirestore.instance
      .collection('produits');

  static bool _isSeeding = false;

  static Future<void> seedProducts() async {
    final produits = AllProductData.Produits; // Récupère la liste locale
    final batch = FirebaseFirestore.instance.batch();

    for (final produit in produits) {
      // On utilise l'id du produit comme ID de document pour éviter les doublons
      final docRef = _produitsRef.doc(produit.id);

      batch.set(docRef, {
        'title': produit.title,
        'description': produit.description,
        'price': produit.price,
        'imageUrl': produit.imageUrl,
        'brand': produit.brand,
        'produitCategoryName': produit.produitCategoryName,
        'quantity': produit.quantity,
      });
    }

    await batch.commit();
  }

  /// Vérifie si la collection est vide avant d'insérer
  static Future<void> seedIfEmpty() async {
    if (_isSeeding) return;

    _isSeeding = true;
    try {
      // On vérifie s'il existe au moins un document
      final snapshot = await _produitsRef.limit(1).get();

      if (snapshot.docs.isEmpty) {
        print('📂 Firestore est vide. Lancement du seeding...');
        await seedProducts();
      } else {
        print('ℹ️ Firestore contient déjà des données. Seeding annulé.');
      }
    } catch (e) {
      print('❌ Erreur lors de la vérification Firestore : $e');
      print('👉 Vérifiez vos règles de sécurité Firestore (Rules) !');
    } finally {
      _isSeeding = false;
    }
  }
}
