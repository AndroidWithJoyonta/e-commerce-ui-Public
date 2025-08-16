import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../widgets/ui_helper.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: kcontainerColor,
            padding: EdgeInsets.all(10)
          ),
          onPressed: () {},
          icon: UiHelper.customImage(
            image: 'categories.png',
            heights: 30,
          ),
        ),

        IconButton(
          onPressed: () {},
          icon: UiHelper.customImage(
            image: 'bell.png',
            heights: 30,
          ),
        ),
      ],
    );
  }
}
