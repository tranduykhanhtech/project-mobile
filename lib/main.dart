import 'package:drink/core/theme/AppTheme.dart';
import 'package:drink/features/auth/presentation/LoginScreen.dart';
import 'package:drink/features/auth/presentation/registerScreen.dart';
import 'package:flutter/material.dart';

import 'features/auth/presentation/ForgotPassWordScreen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context ) {
    return MaterialApp(
      title: "caphe phe phe hehe",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }

}