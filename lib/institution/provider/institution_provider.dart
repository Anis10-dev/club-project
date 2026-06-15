import 'dart:convert';

import 'package:clubs/auth/models/user.dart';
import 'package:clubs/institution/data/model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InstitutionProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Institution> _institutions = [];
  List<Institution> get institutions => _institutions;
  Future<void> getInstitutions() async {
    _isLoading = true;
    notifyListeners();
    debugPrint(user!.accessToken);
    try {
      final url = Uri.parse(
        "https://bpbj8c2v-7140.uks1.devtunnels.ms/api/Institutions",
      );
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer ${user!.accessToken} ",
        },
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        _institutions = data.map((e) => Institution.fromJson(e)).toList();
        notifyListeners();
      } else {
        debugPrint(response.reasonPhrase);
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
