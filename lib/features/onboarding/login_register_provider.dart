import 'package:bytelogik/app_routes.dart';
import 'package:bytelogik/core/services/shared_preference_service.dart';
import 'package:bytelogik/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

class LoginRegisterProvider extends ChangeNotifier {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isRegister = false;
  bool showPassword = false;
  bool isLoading = false;

  ///--Functions
  setLoader(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  setIsRegister(bool value) {
    isRegister = value;
    resetFields();
    notifyListeners();
  }

  showOrHidePassword() {
    showPassword = !showPassword;
    notifyListeners();
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  register() async {
    final users = await Prefs().getStoredUsers();

    // Check if user exists
    if (users.any(
      (user) => user['email'] == emailController.text.trim().toLowerCase(),
    )) {
      showSnackBar(message: 'Email already exists');
      return;
    }

    // Add user to pref
    users.add({
      'name': nameController.text.trim().toLowerCase(),
      'email': emailController.text.trim().toLowerCase(),
      'password': passwordController.text.trim(),
    });
    await Prefs().saveUsers(users).then((value) {
      showSnackBar(message: 'Registered Successfully. Login to explore');
      setIsRegister(false);
      notifyListeners();
    });
  }

  login() async {
    final users = await Prefs().getStoredUsers();
    Map<String, String>? user;

    try {
      user = users.firstWhere(
        (user) =>
            user['email'] == emailController.text.trim().toLowerCase() &&
            user['password'] == passwordController.text.trim(),
      );
      resetFields();
      Prefs().setString(Prefs.email, user['email'] as String);
      navigatorKey.currentState?.pushNamed(
        AppRoutes.home,
        arguments: user['name'],
      );
    } catch (e) {
      showSnackBar(message: 'Invalid email or password');
    }
  }

  resetFields() {
    showPassword = false;
    formKey.currentState?.reset();
    nameController.clear();
    emailController.clear();
    passwordController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    passwordController.dispose();
  }
}
