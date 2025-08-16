import 'package:ecomerce_flutter/model/Product.dart';
import 'package:ecomerce_flutter/screen/Details/details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(product: product,)));
      },
      child: Container(
        color: Colors.white,
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(
                  child: Hero(tag: product.image, child: Image.asset(
                    product.image,
                    width: 150,
                    height: 150, // changed from 13 to 130 for proper square
                    fit: BoxFit.cover,
                  ),)
                ),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    product.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      product.price.toString(),
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),

                    Row(
                      children: List.generate(product.colors.length, (index){
                        return Container(
                          width: 18,
                          height: 18,
                          padding: EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                              color: product.colors[index],
                            shape: BoxShape.circle,

                          ),
                        );
                      }),
                    )
                  ],
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
