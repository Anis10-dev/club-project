import 'dart:convert';

import 'package:clubs/auth/models/user.dart';
import 'package:clubs/auth/screen1.dart';
import 'package:clubs/institution/presentation/screens/institutions_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  // Future<String> signIn(String username, String password) async {
  //   // Simulate a network call for authentication
  //   await Future.delayed(Duration(seconds: 2));
  //   if (username == 'user' && password == 'password') {
  //     return 'fake_token_123';
  //   } else {
  //     throw Exception('Invalid credentials');
  //   }
  // }

  //  POST
  // GET
  // PUT/PATCH
  // DELETE
  Future<void> createAccount(
    BuildContext context,
    String firstname,
    String lastname,
    String email,
    String password,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();
      final response = await http.post(
        Uri.parse('https://bpbj8c2v-7140.uks1.devtunnels.ms/api/Auth/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          // 'Authorization': 'Bearer ',
          // 'ApiKey': 'bpbj8c2v-7140.uks1.devtunnels.ms',
        },
        body: jsonEncode({
          "firstName": firstname,
          "lastName": lastname,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode != 201) {
        debugPrint(response.reasonPhrase);
      }
      final Map data = jsonDecode(response.body);
      user = User.fromJson(data);
      debugPrint(user?.firstName);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => InstitutionsScreen()),
      );
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(
    BuildContext context,

    String email,
    String password,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();
      final response = await http.post(
        Uri.parse('https://bpbj8c2v-7140.uks1.devtunnels.ms/api/Auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          // 'Authorization': 'Bearer ',
          // 'ApiKey': 'bpbj8c2v-7140.uks1.devtunnels.ms',
        },
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode != 200) {
        debugPrint(response.reasonPhrase);
      }
      final Map data = jsonDecode(response.body);
      user = User.fromJson(data);
      debugPrint(user?.firstName);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => InstitutionsScreen()),
      );
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    // Simulate a network call for signing out
    await Future.delayed(Duration(seconds: 1));
  }
}
