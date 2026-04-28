import 'package:ecommerce_projet/projet_e_commerce/const/images.dart';
import 'package:ecommerce_projet/projet_e_commerce/mywidgets/carrousel_image.dart';
import 'package:ecommerce_projet/projet_e_commerce/mywidgets/imagecategorie.dart';
import 'package:ecommerce_projet/projet_e_commerce/pages/mon_menu.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}



class _MyWidgetState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:   Monmenu(),
      appBar: AppBar(
        title: Text("Page d'accueil"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageCarrousel(),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Catégories",
                style: TextStyle(
                  backgroundColor: Colors.black,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(listimagesCategories.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ImageCategorie(
                      titre: listtitresimagesProduits[index],
                      img: listimagesCategories[index],
                    ),
                  );
                }),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Marques",
                style: TextStyle(
                  backgroundColor: Colors.black,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(listimagesCategories.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ImageCategorie(
                      titre: listtitresimagesProduits[index],
                      img: listimagesCategories[index],
                    ),
                  );
                }),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}