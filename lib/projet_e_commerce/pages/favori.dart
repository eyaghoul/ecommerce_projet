import 'package:flutter/material.dart';

class favoriPage extends StatefulWidget {
  const favoriPage({super.key});

  @override
  State<favoriPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<favoriPage> {
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page panier"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Text("To DO....."),
    );
  }
}
