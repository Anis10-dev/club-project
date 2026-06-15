import 'package:clubs/auth/login_page.dart';
import 'package:clubs/auth/models/user.dart';
import 'package:flutter/material.dart';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Builder(
            builder: (context) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => LoginPage()));
                },
                child: Text("Hello, ${user?.firstName}"),
              );
            },
          ),
        ),
      ),
    );
  }
}
