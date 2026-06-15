import 'package:clubs/components/custom_input.dart';
import 'package:flutter/material.dart';

class LoginInput extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginInput({
    super.key,

    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 25,
      children: [
        Text(
          "Welcome back, you've been missed!",
          style: TextStyle(fontSize: 20),
        ),

        CustomInput(controller: emailController, hintText: "Email"),

        CustomInput(
          controller: passwordController,
          hintText: "Password",
          isPassword: true,
        ),
      ],
    );
  }
}
