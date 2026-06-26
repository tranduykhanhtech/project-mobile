import 'package:flutter/material.dart';
import 'package:drink/core/components/AppText.dart';
import 'package:drink/core/constants/AppColors.dart';

class AuthHeader extends StatelessWidget{
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 34),
        Container(
          width: double.infinity,
          height: 77,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading(title),
              const SizedBox(height: 8),
              AppText.body(subtitle),
            ],
          ),
        ),
      ],
    );
  }
}