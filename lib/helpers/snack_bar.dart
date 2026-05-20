import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

class SnackBarr {
  static void showSnackBar(
    BuildContext context,
    String msg, {
    AnimatedSnackBarType type = AnimatedSnackBarType.error,
  }) {
    AnimatedSnackBar.material(
      msg,
      type: type,
      duration: Duration(seconds: 2),
    ).show(context);
  }
}
