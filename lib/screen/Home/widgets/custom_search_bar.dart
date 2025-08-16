
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 55,
      width: double.infinity,
      decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(30)
      ),
      padding: EdgeInsets.symmetric(horizontal: 25,vertical: 5),
      child: Row(
      
        children: [
          Icon(Icons.search,color: Colors.grey,size: 30,),
          const SizedBox(width: 10,),
          Flexible(child:TextField(
            decoration: InputDecoration(
                hintText: "search",
                border: InputBorder.none
      
            ),
          ) ),
          Container(height: 25,width: 1.5,color: Colors.grey,),
          IconButton(onPressed: (){}, icon: Icon(Icons.filter_list_alt,color: Colors.grey,))
        ],
      ),
    );
  }
}

