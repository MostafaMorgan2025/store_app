import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/screens/update_product_page.dart';

class CustomCard extends StatelessWidget {
  CustomCard({
   required this.product,
    super.key,
  });
   ProductModel product;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, UpdateProductPage.id,arguments: product);
      },
      child: Stack(
        children: [
          Container(

            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      blurRadius: 40,
                      color: Colors.grey.withValues(alpha: 0.2),
                      spreadRadius: 0,
                      offset: Offset(10, 10)
                  ),
                ]
            ),
            child: Card(
              elevation: 50,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title.substring(0,6),style: TextStyle(
                      color: Colors.grey,
                      fontSize: 3,
                    ),),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(r'$''${product.price.toString()}',style: TextStyle(
                          fontSize: 16,
                        ),),
                        Icon(Icons.favorite,color: Colors.red,)
                      ],
                    )
                  ],
                ),),
            ),),
          Positioned(
            right: 40,
            top: -1,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
      product.image,
        height: 110,
        width: 110,
        fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
      return const Icon(
      Icons.broken_image,
      size: 80,
      color: Colors.grey,
      );
      },
      ),
    ),
          )
        ],
      ),
    );
  }
}

//asset('assets/image/41V0jWUVzVL._AC_SY1000_.jpg'