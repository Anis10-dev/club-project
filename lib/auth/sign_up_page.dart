import 'package:clubs/auth/login_page.dart';
import 'package:clubs/auth/provider/auth_provider.dart';
import 'package:clubs/components/signup_input.dart';
import 'package:clubs/components/signing_buttob.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  SignUpPage({super.key});
  // add controller for textfield

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.grey.shade300,
      body: Consumer<AuthProvider>(
        builder: (context, provider, child) {
          return SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: SingleChildScrollView(
                  reverse: true,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Bootstrap.shield_lock,
                        size: 85.0,
                        color: Colors.grey.shade700,
                      ),
                      SizedBox(height: 10.0),

                      Text(
                        "Hello again!",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      SignUpInput(
                        emailController: emailController,
                        firstNameController: firstNameController,
                        lastNameController: lastNameController,
                        passwordController: passwordController,
                      ),
                      SizedBox(height: 25),

                      SigningButtob(
                        isLoading: provider.isLoading,
                        text: "Sign Up",
                        onPressed:
                            () => provider.createAccount(
                              context,
                              firstNameController.text,
                              lastNameController.text,
                              emailController.text,
                              passwordController.text,
                            ),
                      ),
                      SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already a member?"),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            },
                            child: Text(
                              "  Sign in",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrangeAccent,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(15.5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Brand(Brands.google, size: 55.0),
                          ),
                          SizedBox(width: 25.0),
                          Container(
                            padding: EdgeInsets.all(15.5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Icon(BoxIcons.bxl_apple, size: 55.0),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
