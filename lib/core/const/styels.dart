import 'package:flutter/material.dart';
import 'package:localit/core/widget/subtitel.dart';
import 'package:localit/core/widget/titel_text.dart';


class Buttons {
  static Widget elevatedButton({
    required Function() onPressed,
    required String text,
    Color? colortext,
    Color? backgroundColors,
  }) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 10,
          backgroundColor: backgroundColors,
          padding: const EdgeInsets.symmetric(
            vertical: 10,
          ),
        ),
        onPressed: onPressed,
        child: TitelText(
          text: text,
          color: colortext ?? Colors.black,
          fontWeight: FontWeight.w500,
          fontSize: 24,
        ));
  }

  static Widget elevatedButtonicon({
    required Function() onPressed,
    required String text,
    required IconData icon,
    Color backgroundColors = Colors.cyan,
    Color? iconcolor,
    Color? color,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        elevation: 10,
        backgroundColor: backgroundColors,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
      ),
      icon: Icon(
        icon,
        color: color ?? Colors.white,
      ),
      onPressed: onPressed,
      label: SubTitel(
        text: text,
        color: color ?? Colors.black,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  static iconbutton(
      {required Function() onPressed,
      required IconData icon,
      Color? backgroundColor,
      double? size,
      Color color = Colors.red}) {
    return IconButton(
      style: IconButton.styleFrom(
        elevation: 4,
        backgroundColor: backgroundColor,
      ),
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: color,
        size: size,
      ),
    );
  }
}