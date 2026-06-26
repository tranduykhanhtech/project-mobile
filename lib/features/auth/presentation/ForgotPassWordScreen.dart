
import 'package:drink/core/components/AppText.dart';
import 'package:drink/core/constants/AppColors.dart';
import 'package:drink/features/auth/presentation/widgets/AuthHeader.dart';
import 'package:drink/core/constants/AppSizes.dart';
import 'package:drink/features/auth/presentation/widgets/AuthInput.dart';
import 'package:drink/features/auth/presentation/widgets/PrimaryButton.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget{
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSizes.screenPadding,
          child: Column(
            children: [
              AuthHeader(
                title: "Forgot Password",
                subtitle: "Enter your email to receive a reset link.",
              ),
              const SizedBox(height: 50),
              AuthInput(
                label: "Email Address",
                hintText: "yourname@domain.com",
                inputType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 27),
              Container(
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: () {print("Forgot Password tapped");},
                  child: AppText(
                    "Resend after 00:36",
                    14,
                    FontWeight.normal,
                    AppColors.primary,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const Spacer(),
              const SizedBox(height: 30),
              // Sign up button
              PrimaryButton(
                buttonContext: 'Send reset link',
                onPressed: () {
                  print("Send reset link pressed");
                },
              ),
              const SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: AppText(
                      "Back to Sign In >",
                      14,
                      FontWeight.bold,
                      AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 39),
            ],
          ),

        ),
      ),
    );
  }
}