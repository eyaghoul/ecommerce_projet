import 'dart:convert';

import 'package:ecommerce_projet/projet_e_commerce/model/class_produit_panier.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PanierProvider with ChangeNotifier {
  List<ProduitPanier> _panier = [];

  List<ProduitPanier> get Panier {
    return _panier;
  }
  PanierProvider() {
    readCart();
  }
// enregistrement du contenu du panier
Future <void> saveCart() async {
  SharedPreferences data=await SharedPreferences.getInstance();
  //sauvegarder panier
  //data.setString('savecart',"XX");
  //data.setStringList("sacecart",List<string>);
  String jsonCart=json.encode(_panier.map((p) => p.toMap()).toList()); 

  print("sauvegarde du panier : ${_panier.length} articles  "); 
  await data.setString("savecart", jsonCart);

}

 Future <void> readCart() async {
  SharedPreferences data=await SharedPreferences.getInstance();
  String? jsonCart=data.getString("savecart");
  if(jsonCart==null){
    _panier=[];
    notifyListeners();
  }
  else {
    List<dynamic> decodedCart=json.decode(jsonCart);
    _panier=decodedCart.map((item) => ProduitPanier.fromMap(item)).toList();
    print("recuperation des articles: ${_panier.length} articles");
    notifyListeners();
  }
 }
  
 
  


  void ajouterProduit(ProduitPanier nouveauProduit) {
    try {
      // Check if product already exists
      final produitTrouve = _panier.firstWhere(
        (art) => art.id == nouveauProduit.id,
      );

      // If found → increase quantity
      produitTrouve.quantite += 1;
    } catch (e) {
      // If not found → add new product
      print("Ajout new produit : ${nouveauProduit.title}");
      _panier.add(
        ProduitPanier(
          id: nouveauProduit.id,
          title: nouveauProduit.title,
          description: nouveauProduit.description,
          price: nouveauProduit.price,
          imageUrl: nouveauProduit.imageUrl,
          quantite: 1,
        ),
      );
    }

    notifyListeners();
  }
  void augmenterQuantite(String id) {
    final index = _panier.indexWhere((p) => p.id == id);
    if (index != -1) {
      _panier[index].quantite += 1;
      notifyListeners();
    }
  }


  void diminuerQuantite(String id) {
    final index = _panier.indexWhere((p) => p.id == id);
    if (index != -1 && _panier[index].quantite > 1) {
      _panier[index].quantite -= 1;
      if (_panier[index].quantite <= 0){
        _panier.removeAt(index);
      }
      notifyListeners();
    }
  }
  
}