import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextAlign align;
  final double size;
  final Color? color;
  final FontWeight weight;
  final TextOverflow textOverflow;
  final TextDecoration textDecoration;

  final int? maxLines;

  const AppText(this.text,
      {super.key,
        this.align = TextAlign.start,
        this.size = 16.0,
        this.color,
        this.weight = FontWeight.normal,
        this.textOverflow = TextOverflow.visible,
        this.textDecoration = TextDecoration.none,
        this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: Theme.of(context).textTheme.bodySmall!.copyWith(
        color: color, fontSize: size, fontWeight: weight,
      ),
      overflow: textOverflow,
      maxLines: maxLines,
    );
  }
}

class AppHeaderText extends StatelessWidget {
  final String text;
  final TextAlign align;
  final double size;
  final Color? color;
  final FontWeight weight;
  final TextOverflow textOverflow;
  final TextDecoration textDecoration;
  final int? maxLines;

  const AppHeaderText(this.text,
      {super.key,
        this.align = TextAlign.start,
        this.size = 16.0,
        this.color,
        this.weight = FontWeight.normal,
        this.textOverflow = TextOverflow.visible,
        this.textDecoration = TextDecoration.none,
        this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: Theme.of(context).textTheme.bodySmall!.copyWith(
        color: color, fontSize: size, fontWeight: weight,
      ),
      overflow: textOverflow,
      maxLines: maxLines,
    );
  }
}
