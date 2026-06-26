
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/AppColors.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  const AppText(
    this.text,
    this.fontSize,
    this.fontWeight,
    this.color,{
    super.key,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  const AppText.heading(
      this.text,{
        super.key,
        this.fontSize = 32,
        this.fontWeight = FontWeight.w600,
        this.color = AppColors.textMain,
        this.maxLines,
        this.overflow,
        this.textAlign
      }
  );

  const AppText.title(
      this.text,{
        super.key,
        this.fontSize = 16,
        this.fontWeight = FontWeight.w600,
        this.color = AppColors.textMain,
        this.maxLines,
        this.overflow,
        this.textAlign
      }
      );

  const AppText.body(
      this.text,{
        super.key,
        this.fontSize = 14,
        this.fontWeight = FontWeight.normal,
        this.color = AppColors.border,
        this.maxLines,
        this.overflow,
        this.textAlign
      }
  );

  const AppText.price(
      this.text,{
        super.key,
        this.fontSize = 32,
        this.fontWeight = FontWeight.w600,
        this.color = AppColors.primary,
        this.maxLines,
        this.overflow,
        this.textAlign
      }
      );


  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.sora(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color
      ),
    );
  }

}