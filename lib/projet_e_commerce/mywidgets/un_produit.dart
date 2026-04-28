import 'package:ecommerce_projet/projet_e_commerce/model/class_produit.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class WidgetProduit extends StatefulWidget {
  Produit produit = Produit(
    id: '',
    title: ' ',
    description: '',
    price: 0,
    imageUrl: '',
    brand: '',
    produitCategoryName: '',
    quantity: 10,
  );
  WidgetProduit({super.key, required this.produit});
  @override
  // ignore: library_private_types_in_public_api
  _WidgetProduitState createState() => _WidgetProduitState();
}

class _WidgetProduitState extends State<WidgetProduit> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Image.network(
                    widget.produit.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Badge(
                      label: Text('New', style: TextStyle(color: Colors.white)),
                      backgroundColor: Colors.purple,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.produit.description,
                    maxLines: 3,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  Text(
                    '${widget.produit.price} tnd',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Quantité : ${widget.produit.quantity}",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
