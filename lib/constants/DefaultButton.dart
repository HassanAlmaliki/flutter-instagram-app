import 'package:flutter/material.dart';

Widget defaultButton(String text, Function() press) {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: TextButton(
      style: TextButton.styleFrom(
          foregroundColor: Colors.white, shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: const Color(0x9E2655CC)),
      onPressed: press,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          color: Colors.white,
        ),),),);}

