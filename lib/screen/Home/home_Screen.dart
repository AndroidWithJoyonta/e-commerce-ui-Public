import 'package:ecomerce_flutter/constants.dart';
import 'package:ecomerce_flutter/model/Product.dart';
import 'package:ecomerce_flutter/screen/Home/widgets/category_item.dart';
import 'package:ecomerce_flutter/screen/Home/widgets/custom_search_bar.dart';
import 'package:ecomerce_flutter/screen/Home/widgets/home_app_bar.dart';
import 'package:ecomerce_flutter/screen/Home/widgets/image_slider.dart';
import 'package:ecomerce_flutter/screen/Home/widgets/product_item.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentSlider = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kcontainerColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 35),
              //custom app bar
              const HomeAppBar(),
              const SizedBox(height: 20),
              //custom search bar
              const CustomSearchBar(),
              const SizedBox(height: 20),
              MyImageSlider(
                currentSider: currentSlider,
                onChange: (value) {
                  setState(() {
                    currentSlider = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              const CategoryItem(),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Special for you',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See more',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.78,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: products.length,
                itemBuilder: (__, index) {
                  return ProductItem(product: products[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
