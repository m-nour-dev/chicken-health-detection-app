import 'package:flutter/material.dart';

import 'dart:async';

class SessionService with ChangeNotifier {
  bool _isLoggedIn = false;
  final StreamController<bool> _loggedInStreamController =
      StreamController<bool>.broadcast();

  bool get isLoggedIn => _isLoggedIn;
  Stream<bool> get stream => _loggedInStreamController.stream;

  Future<void> login(String email, String password) async {
    // Simulate API call or authentication logic
    await Future.delayed(const Duration(seconds: 1));
    if (email == "test@test.com" && password == "password") {
      _isLoggedIn = true;
      _loggedInStreamController.add(_isLoggedIn);
      notifyListeners();
    } else {
      _isLoggedIn = false;
      throw Exception("Invalid credentials");
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _loggedInStreamController.add(_isLoggedIn);
    notifyListeners();
  }

  @override
  void dispose() {
    _loggedInStreamController.close();
    super.dispose();
  }
}
