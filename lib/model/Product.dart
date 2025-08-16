import 'package:flutter/material.dart';

class Product {
  final String title;
  final String description;
  final String image;
  final String review;
  final String seller;
  final double price;
  final List<Color> colors;
  final String category;
  final double rate;
  int quantity;

  Product({
    required this.title,
    required this.description,
    required this.image,
    required this.review,
    required this.seller,
    required this.price,
    required this.colors,
    required this.category,
    required this.rate,
    required this.quantity, // default quantity to 1
  });

}
  List<Product> products = [
    Product(
      title: "Wireless Headphones",
      description: "High-quality over-ear wireless headphones with noise cancellation.",
      image: "assets/images/headphones.png",
      review: "4.5k reviews",
      seller: "Tech Store",
      price: 59.99,
      colors: [Colors.black, Colors.blue, Colors.red],
      category: "Electronics",
      rate: 4.6,
      quantity: 1,
    ),
    Product(
      title: "Smart Watch",
      description: "Water-resistant smart watch with health tracking features.",
      image: "assets/images/smartwatch.png",
      review: "2.3k reviews",
      seller: "Gadget World",
      price: 129.99,
      colors: [Colors.black, Colors.white, Colors.green],
      category: "Wearables",
      rate: 4.4,
      quantity: 1,
    ),
    Product(
      title: "Gaming Mouse",
      description: "Ergonomic gaming mouse with RGB lighting and high DPI sensor.",
      image: "assets/images/mouse.png",
      review: "1.8k reviews",
      seller: "GamePro",
      price: 39.99,
      colors: [Colors.black, Colors.red],
      category: "Gaming",
      rate: 4.7,
      quantity: 1,
    ),
    Product(
      title: "Bluetooth Speaker",
      description: "Portable Bluetooth speaker with deep bass and long battery life.",
      image: "assets/images/speaker.png",
      review: "3.1k reviews",
      seller: "Sound Hub",
      price: 49.99,
      colors: [Colors.blue, Colors.orange],
      category: "Audio",
      rate: 4.5,
      quantity: 1,
    ),
  ];



