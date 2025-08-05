import 'package:car_inventry/utilities/app_colors.dart';
import 'package:flutter/cupertino.dart';

class BigText extends StatelessWidget {
  final String text;
  final double size;
  final Color color;

  const BigText({
    super.key, 
    required 
    this.text,
    this.size = 24,
    this.color = AppColors.mainBlackColor,
    });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        fontFamily: 'roboto',
        fontWeight: FontWeight.bold
      ),
    );
  }
}
