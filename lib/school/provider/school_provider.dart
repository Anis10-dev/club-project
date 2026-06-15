import 'dart:convert';

import 'package:clubs/auth/models/user.dart';
import 'package:clubs/school/data/model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SchoolProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<School> _schools = [];
  List<School> get schools => _schools;

  Future<void> getSchoolsFromInstitution(String institutionId) async {
    try {
      _isLoading = true;
      notifyListeners();
      final url = Uri.parse(
        'https://bpbj8c2v-7140.uks1.devtunnels.ms/api/Schools/$institutionId',
      );
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          "Authorization": "Bearer ${user!.accessToken} ",
        },
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        debugPrint(data.toString());
        _schools = data.map((e) => School.fromJson(e)).toList();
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
