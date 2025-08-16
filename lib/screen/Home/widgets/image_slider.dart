import 'package:ecomerce_flutter/screen/widgets/ui_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyImageSlider extends StatelessWidget {
  final int currentSider;
  final Function(int) onChange;
  final List<String> image ;

  const MyImageSlider({
    super.key,
    required this.onChange,
    required this.currentSider,
    this.image = const['slider1.png','slider2.png']
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 220,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: PageView.builder(
              itemCount: image.length,
              scrollDirection: Axis.horizontal,
              allowImplicitScrolling: true,
              onPageChanged: onChange,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (context,i){
                return  UiHelper.customImage(image: image[i], fit: BoxFit.fill);
              },

            ),
          ),
        ),
        Positioned.fill(
          bottom: 10,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                image.length,
                (index) => AnimatedContainer(
                  duration: Duration(microseconds: 300),
                  width: currentSider == index ? 15 : 6,
                  height: 8,
                  margin: EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: currentSider == index
                        ? Colors.black
                        : Colors.transparent,
                    border: Border.all(color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
