
import 'package:drink/core/constants/AppColors.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget{
  final String buttonContext;
  final VoidCallback? onPressed;

  const PrimaryButton({
    super.key,
    required this.buttonContext,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Text(
          buttonContext,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

}