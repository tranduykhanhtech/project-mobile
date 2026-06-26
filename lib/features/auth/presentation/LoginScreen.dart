
import 'package:drink/core/components/AppText.dart';
import 'package:drink/core/constants/AppColors.dart';
import 'package:drink/features/auth/presentation/widgets/AuthHeader.dart';
import 'package:drink/core/constants/AppSizes.dart';
import 'package:drink/features/auth/presentation/widgets/AuthInput.dart';
import 'package:drink/features/auth/presentation/widgets/PrimaryButton.dart';
import 'package:flutter/material.dart';
import 'registerScreen.dart';
import 'ForgotPassWordScreen.dart';

class LoginScreen extends StatelessWidget{
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSizes.screenPadding,
          child: Column(
            children: [
              AuthHeader(
                title: "Welcome back",
                subtitle: "Sign In to continue your coffee journey.",
              ),
              const SizedBox(height: 50),
              AuthInput(
                  label: "Email Address",
                  hintText: "yourname@domain.com",
                  inputType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),
              AuthInput(
                label: "Password",
                hintText: "Create a password",
                isPassword: true,
              ),
              const SizedBox(height: 10),
              Container(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    print("Forgot Password tapped");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: AppText(
                    "Forgot Password?",
                    14,
                    FontWeight.normal,
                    AppColors.primary,
                  ),
                ),
              ),
              const Spacer(),
              const SizedBox(height: 30),
              // Login button
              PrimaryButton(
                buttonContext: 'Sign In',
                onPressed: () {
                  print("Sign In tapped");
                },
              ),
              const SizedBox(height: 26),
              // Login with Google
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: (){print("Login with gg");},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network('https://tse2.mm.bing.net/th/id/OIP.jYUEQ5iDArrERw6TrwY5xwHaHk?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
                        width: 24,
                        height: 24,
                      ),

                      const SizedBox(width: 12),
                      AppText.title("Sign In with Google"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              // Create account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(
                    "Don't have an account? ",
                    14,
                    FontWeight.normal,
                    AppColors.border,
                  ),
                  GestureDetector(
                    onTap: () {
                      print("Register tapped");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const RegisterScreen()
                        ),
                      );
                    },
                    child: AppText(
                      "Sign Up now",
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