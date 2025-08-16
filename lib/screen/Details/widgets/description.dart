import 'package:ecomerce_flutter/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class myDescription extends StatelessWidget {
  final String description;
  const myDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 130,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: kprimaryColor,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Text("Description",style: TextStyle(color: Colors.white,fontSize: 16),),
            ),
             Text("Space",style: TextStyle(color: Colors.black,fontSize: 16),),
             Text("Reviews",style: TextStyle(color: Colors.black,fontSize: 16),),
          ],

        ),
        SizedBox(height: 8,),
        Text(description,)
      ],
    );
  }
}
