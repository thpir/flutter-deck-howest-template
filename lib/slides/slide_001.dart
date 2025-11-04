import 'package:flutter/material.dart';
import 'package:flutter_deck_howest_template/howest_style.dart';

class Slide001 extends StatelessWidget {
  const Slide001({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        "Introduction",
        style: HowestStyle.howestTextTheme.display.copyWith(
          color: HowestStyle.onPrimaryColor,
        ),
      ),
    );
  }
}
