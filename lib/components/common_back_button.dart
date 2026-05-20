import 'package:flutter/material.dart';

class CommonBackButton extends StatelessWidget {
  const CommonBackButton({
     this.color,
     this.size,
    super.key,
  });
     final Color? color;
     final double? size;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      color: color,
      onPressed: (){
        Navigator.of(context).pop();
    },
     icon: Icon(
      Icons.arrow_back_ios,
      size: size,
      ));
  }
}