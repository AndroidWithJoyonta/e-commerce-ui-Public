 import 'package:ecomerce_flutter/model/Product.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class CartProvider extends ChangeNotifier
{

  final List<Product> _cart =[];

  List<Product> get cart => _cart;

  void toggleFavarate(Product product){

    if(_cart.contains(product)){
      for(Product elements in _cart){
        elements.quantity++;
      }
    }else{
      _cart.add(product);
    }
    notifyListeners();
  }
  static CartProvider of(BuildContext context,
  {bool listener = true}){
    return Provider.of<CartProvider>(
      context,
      listen: listener
    );
  }

}