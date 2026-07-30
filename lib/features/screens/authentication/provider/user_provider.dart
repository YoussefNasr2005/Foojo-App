import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String? _userName;
  String? _userEmail;
  String? _userPassWord;

  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userPassword => _userPassWord;

  void updateUserData({required String userName,required String userEmail,required String userPassWord}) {
    _userName = userName;
    _userEmail = userEmail;
    _userPassWord = userPassWord;
    notifyListeners();
  }
}
