import 'package:clubs/components/custom_input.dart';
import 'package:flutter/material.dart';

class SignUpInput extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const SignUpInput({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 25,
      children: [
        Text(
          "Please sign up to create an account!",
          style: TextStyle(fontSize: 20),
        ),

        CustomInput(controller: firstNameController, hintText: "First name"),

        CustomInput(controller: lastNameController, hintText: "Last name"),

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
