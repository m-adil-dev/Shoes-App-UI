
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final double price;
  final String imageUrl;
  final Color backroundcolor;
  const ProductCard({
    super.key , 
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.backroundcolor,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      color: backroundcolor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 5,),
          Text("\$$price", style: Theme.of(context).textTheme.bodySmall),
          SizedBox(height: 5,),
          Image.asset(imageUrl,height: 200,)
        ],
      ),
    ) ;
  }
}