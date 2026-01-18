import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  bool _isFemale = true;
  String _firstName = '';
  String _lastName = '';
  int _age = 0;
  String _place = '';
  bool _isVeiled = false;

  bool get isFemale => _isFemale;
  String get firstName => _firstName;
  String get lastName => _lastName;
  int get age => _age;
  String get place => _place;
  bool get isVeiled => _isVeiled;

  void setGender(bool female) {
    _isFemale = female;
    notifyListeners();
  }

  void setUserInfo({
    required String firstName,
    required String lastName,
    required int age,
    required String place,
    bool isVeiled = false,
  }) {
    _firstName = firstName;
    _lastName = lastName;
    _age = age;
    _place = place;
    _isVeiled = isVeiled;
    notifyListeners();
  }
}
