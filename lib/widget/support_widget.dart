import 'package:flutter/material.dart';

class SupportWidget {
  static TextStyle boldTextFieldStyle() {
    return const TextStyle(
        fontSize: 28.0, fontWeight: FontWeight.bold, color: Colors.black);
  }

  static TextStyle lightTextFieldStyle() {
    return const TextStyle(
        fontSize: 18.0, color: Colors.black45, fontWeight: FontWeight.w500);
  }

  static TextStyle categoryTextFieldStyle() {
    return const TextStyle(
        fontSize: 20.0, fontWeight: FontWeight.bold, color: Colors.black);
  }
}
