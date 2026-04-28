import 'package:ecommerce_projet/projet_e_commerce/pages/favori.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/home_page.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/page_user.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/panier.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/produit_list.dart';
import 'package:flutter/material.dart';
class BarreNavigationScreen extends StatefulWidget {
  const BarreNavigationScreen({super.key});

  @override
  State<BarreNavigationScreen> createState() => _BarreNavigationScreenState();
}

class _BarreNavigationScreenState extends State<BarreNavigationScreen> {
int selectedIndex = 0;
  List<Widget> myPages=[
    HomePage(),
    UserInfoPage(),
    PanierPage(),
    favoriPage(),
    ProduitlistPage()
  ];
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(bottomNavigationBar: BottomNavigationBar(
       onTap: (index){
        setState(() {
          selectedIndex =index;
        });
        
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.grey,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.white,
      
     
      currentIndex: selectedIndex,
      items:   [
      BottomNavigationBarItem(icon: Icon(Icons.home),label: "Accueil"),
      BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profil"),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Panier"),
      BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favoris"),
      BottomNavigationBarItem(icon: Icon(Icons.list),label: "Liste" ),

    ])
      ,appBar: AppBar(title: Text("page 1")),
    body: myPages[selectedIndex]
    );
  }
}