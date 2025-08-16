import 'package:ecomerce_flutter/Provider/cart_provider.dart';
import 'package:ecomerce_flutter/constants.dart';
import 'package:ecomerce_flutter/model/Product.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddtoCart extends StatelessWidget {
  final Product product;

  const AddtoCart({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = CartProvider.of(context);
    return GestureDetector(
      onTap: () {
        provider.toggleFavarate(product);
       const snackBar = SnackBar(

          content: Text(
            'Successfully Added',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.white,
            ),
          ),
          duration: Duration(seconds: 1),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: kprimaryColor,
          ),
          child: Text(
            'Add To Card',
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
