import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Monmenu extends StatefulWidget {
  const Monmenu({super.key});

  @override
  State<Monmenu> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Monmenu> {
  // ignore: non_constant_identifier_names
  var SelectedMenu=true;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("eya"),
            accountEmail: Text("eya.g@example.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage:
                  NetworkImage("https://sl.bing.net/djswMdAcR0m"),
            ),
          ),

          ListTile(
            selected: SelectedMenu,
            selectedColor: Colors.red,
            leading: Icon(Icons.home),
            title: Text("Accueil"),
            onTap: () {
              Navigator.pushNamed(context, '/home');
              setState(() {
                SelectedMenu =!SelectedMenu;
              });
            },
          ),

          ListTile(
            selected: SelectedMenu,
            leading: Icon(Icons.favorite),
            title: Text("Favoris"),
            onTap: () {
              Navigator.pushNamed(context, '/favoris');
            },
          ),

          ListTile(
            selected: SelectedMenu,
            leading: Icon(Icons.shopping_cart),
            title: Text("Panier"),
            onTap: () {
              Navigator.pushNamed(context, '/panier');
              setState(() {
                SelectedMenu =!SelectedMenu;
              });
            },
          ),
          ListTile(
            selected: SelectedMenu,
            leading: Icon(Icons.list),
            title: Text("Liste des produits"),
            onTap: () {
              Navigator.pushNamed(context, '/liste_produits');
              setState(() {
                SelectedMenu =!SelectedMenu;
              });
            },
          ),

          ListTile(
            selected: SelectedMenu,
            leading: Icon(Icons.account_circle),
            title: Text("Mon compte"),
            onTap: () {
              Navigator.pushNamed(context, '/mon_compte');

              setState(() {
                SelectedMenu =!SelectedMenu;
              });
            },
          ),
          

          ListTile(
            selected: SelectedMenu,
            leading: Icon(Icons.logout),
            title: Text("Déconnexion"),
            onTap: () {
              SystemNavigator.pop();
              //exit(0);
            },
          ),
        ],
      ),
    );
  }
}