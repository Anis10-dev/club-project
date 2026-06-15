import 'dart:convert';

import 'package:clubs/auth/models/user.dart';
import 'package:clubs/clubs/data/model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ClubProvider with ChangeNotifier {
  bool _isloading = false;
  bool get isLoading => _isloading;

  List<Club> _clubs = [];
  List<Club> get clubs => _clubs;

  Future<void> getClubsFromSchool(String schoolId) async {
    try {
      _isloading = true;
      notifyListeners();
      final url = Uri.parse(
        "https://bpbj8c2v-7140.uks1.devtunnels.ms/api/Club/school/$schoolId",
        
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
        _clubs = data.map((e) => Club.fromJson(e)).toList();
        notifyListeners();
      } else {
        debugPrint(response.reasonPhrase);
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }
}
