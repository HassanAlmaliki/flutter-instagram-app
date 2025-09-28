import 'package:flutter/material.dart';

Widget myInkWell(String title, Function() press) {
  return InkWell(
    // ignore: sort_child_properties_last
    child: Text(
      title,
      style:const TextStyle(
          fontWeight: FontWeight.w700,
          color: Color(0xFF3064EB),
          fontSize: 20,
          fontStyle: FontStyle.italic
      ),
    ),
    onTap: press,
  );
}
