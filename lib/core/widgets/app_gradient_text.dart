import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class AppGradientText extends StatelessWidget {
  const AppGradientText({super.key, required this.text, required this.style, this.textAlign});

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return GradientText(
      text,
      style: style,
      colors: const [
        Color(0xFF17A663),
        Color(0xFF006152),
      ],
      gradientDirection: GradientDirection.rtl,
      textAlign: textAlign,
    );
  }
}
