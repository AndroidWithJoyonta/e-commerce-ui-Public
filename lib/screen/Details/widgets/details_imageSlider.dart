import 'package:flutter/cupertino.dart';

class DetailsImageslider extends StatelessWidget {
  final String image;
  final Function(int) onValueChange;

  const DetailsImageslider({
    super.key,
    required this.image,
    required this.onValueChange,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: PageView.builder(
        itemCount: image.length,
        onPageChanged: onValueChange,
        itemBuilder: (context, index) {
          return Hero(tag:image,child: Image.asset(image));
        },
      ),
    );
  }
}
