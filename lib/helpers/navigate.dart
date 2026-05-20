import 'package:flutter/material.dart';

class Navigate {
  static void navigateTo(BuildContext context, Widget widget){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> widget));
  }
}