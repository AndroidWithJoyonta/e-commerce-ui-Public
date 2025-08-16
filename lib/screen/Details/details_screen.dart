import 'package:ecomerce_flutter/constants.dart';
import 'package:ecomerce_flutter/model/Product.dart';
import 'package:ecomerce_flutter/screen/Details/widgets/addto_cart.dart';
import 'package:ecomerce_flutter/screen/Details/widgets/description.dart';
import 'package:ecomerce_flutter/screen/Details/widgets/details_app_bar.dart';
import 'package:ecomerce_flutter/screen/Details/widgets/details_imageSlider.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatefulWidget {
  final Product? product;

  const DetailsScreen({super.key, this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int currentImage = 0;
  int currentColor = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AddtoCart(product: widget.product!),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: kcontainerColor,
      body: SafeArea(
        child: Column(
          children: [
            //details app bar
            DetailsAppBar(),
            SizedBox(height: 10),
            //details Image slider
            DetailsImageslider(
              image: widget.product!.image,
              onValueChange: (index) {
                setState(() {
                  currentImage = index;
                });
              },
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.product!.image.length,
                (index) => AnimatedContainer(
                  duration: Duration(microseconds: 300),
                  width: currentImage == index ? 10 : 5,
                  height: 8,
                  margin: EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: currentImage == index
                        ? Colors.black
                        : Colors.transparent,
                    border: Border.all(color: Colors.black),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  topLeft: Radius.circular(10),
                ),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product!.title,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "\$${widget.product!.price}",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacer(),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: "Seller: ",
                                style: TextStyle(fontSize: 16),
                              ),
                              TextSpan(
                                text: widget.product!.seller,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 25,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: kprimaryColor,
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.star, color: Colors.yellow, size: 15),
                              SizedBox(width: 5),
                              Text(
                                widget.product!.rate.toString(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                        Center(
                          child: Text(
                            widget.product!.review,
                            style: TextStyle(),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: List.generate(widget.product!.colors.length, (
                        index,
                      ) {
                        return GestureDetector(
                          onTap: () {
                            currentColor = index;
                          },
                          child: AnimatedContainer(
                            duration: Duration(microseconds: 300),
                            width: 40,height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: currentColor == index
                                ? Colors.white
                                  : widget.product?.colors[index],
                              border: currentColor == index?
                                  Border.all(
                                    color: widget.product!.colors[index]
                                  ):null
                            ),
                            padding: currentColor == index
                            ? EdgeInsets.all(2)
                            :null,
                            margin: EdgeInsets.only(right: 10),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 15,),
                    //Desription
                    myDescription(description: widget.product!.description,)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
