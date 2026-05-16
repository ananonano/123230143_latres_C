import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  
  var isLoginFailed = false.obs;

  void login() async {
    String username = usernameController.text;
    String password = passwordController.text;

    if (username.isNotEmpty && password == '123230143') {
      isLoginFailed.value = false;
      
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('username', username);
      
      Get.offAllNamed(AppRoutes.home);
    } else {
      isLoginFailed.value = true;
    }
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    Get.offAllNamed(AppRoutes.login);
  }
}