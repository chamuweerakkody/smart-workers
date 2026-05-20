import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.width = 202,
    this.height = 138
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      child: Image.asset(
        "assets/icons/logo.png",
        width: width,
        height: height,
      ),
    );
  }
}