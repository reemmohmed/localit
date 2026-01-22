import 'package:flutter/material.dart';
import 'package:localit/core/widget/titel_text.dart';
import 'package:shimmer/shimmer.dart';

class TextAppShammer extends StatelessWidget {
  const TextAppShammer({super.key, required this.lable, this.fontSize = 25});
  final String lable;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      period: const Duration(seconds: 7),
      baseColor: Colors.lightGreenAccent,
      highlightColor: Colors.cyan,
      child: TitelText(text: lable, fontSize: fontSize),
    );
  }
}
