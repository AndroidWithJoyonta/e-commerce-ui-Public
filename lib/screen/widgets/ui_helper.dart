import 'dart:ffi';

import 'package:flutter/cupertino.dart';

class UiHelper{

  static customImage({required String image,double? heights, BoxFit? fit}){
    return Image.asset("assets/images/$image",height: heights, fit:fit ,);
  }
}