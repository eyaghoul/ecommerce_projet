import 'package:ecommerce_projet/projet_e_commerce/mywidgets/un_produit.dart';
import 'package:ecommerce_projet/projet_e_commerce/model/class_produit.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProduitlistPage extends StatefulWidget {
  const ProduitlistPage({super.key});

  @override
  State<ProduitlistPage> createState() => _ProduitlistPageState();
}

class _ProduitlistPageState extends State<ProduitlistPage> {
  final CollectionReference _produitsRef = FirebaseFirestore.instance
      .collection('produits');

  /// Utilise le factory fromMap du modèle pour plus de propreté
  Produit _docToProduit(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Produit.fromMap(data).copyWith(id: doc.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des produits"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _produitsRef.snapshots(), // mise à jour en temps réel
        builder: (context, snapshot) {
          // Chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Erreur
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    "Erreur de chargement :\n${snapshot.error}",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          // Collection vide
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Aucun produit trouvé",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Conversion des documents en objets Produit
          final produits = snapshot.data!.docs
              .map((doc) => _docToProduit(doc))
              .toList();

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              itemCount: produits.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final produit = produits[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/detail', arguments: produit);
                  },
                  child: WidgetProduit(produit: produit),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
