import 'package:Dopamine.fit/core/constants.dart';
import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  GradientText({super.key, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    final Gradient gradient = LinearGradient(
      colors: [
        Color(0xffF4C430), // Saffron
        Color(0xffFFDF00), // Gold
      ],
    );

    // Create a Shader from the gradient and the text bounds
    final shader = gradient.createShader(
      Rect.fromLTWH(0, 0, 200, 70),
    );
    return Text(
      text,
      style: style != null
          ? style!.copyWith(
              // Apply the shader to the text
              foreground: Paint()..shader = shader,
            )
          : TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.w700,
              fontFamily: poppinsFont,
              letterSpacing: -0.7,
              fontStyle: FontStyle.italic,
            ).copyWith(
              // Apply the shader to the text
              foreground: Paint()..shader = shader,
            ),
      textAlign: TextAlign.center,
    );
  }
}
