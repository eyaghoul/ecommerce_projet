import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_projet/projet_e_commerce/const/images.dart';
import 'package:flutter/material.dart';

class ImageCarrousel extends StatelessWidget {
  const ImageCarrousel({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height*0.3,
      width: MediaQuery.of(context).size.width*0.9,
      child: CarouselSlider(
        options: CarouselOptions(autoPlay: true,viewportFraction: 1.0),
        items: [
          Image.asset(listimagesCarrousel[0],fit: BoxFit.cover,),
          Image.asset(listimagesCarrousel[1],fit: BoxFit.cover,),
          Image.asset(listimagesCarrousel[2],fit: BoxFit.cover,),
          Image.asset(listimagesCarrousel[3],fit: BoxFit.cover,),
        ])
    );
    
  }
}