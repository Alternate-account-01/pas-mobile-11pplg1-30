import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pas_mobile_11_pplg_1_30/models/LoginModel.dart';
import 'package:pas_mobile_11_pplg_1_30/utils/client_network.dart';

class LoginApiController extends GetxController {
  TextEditingController user = TextEditingController();
  TextEditingController pass = TextEditingController();

  RxBool isLoading = false.obs;

  var username = "".obs;
  var email = "".obs;


  static bool _checkedLoginOnce = false;

  @override
  void onInit() {
    super.onInit();
    if (!_checkedLoginOnce) {
      _checkedLoginOnce = true;
      _checkLoginStatus();
    }
    loadUserData();
  }

  Future<void> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(AppRoutes.bottomnav);
    }
  }

  Future<void> saveUserData({
    required String username,
    String? email,
    String? profilePicture,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    if (email != null) await prefs.setString('email', email);

    loadUserData();
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? "";
    email.value = prefs.getString('email') ?? "";
  }

  // ✅ Login API (manual login)
  void loginAPI() async {
    isLoading.value = true;
    try {
      final response = await ClientNetwork.postData("latihan/login", {
        "username": user.text,
        "password": pass.text,
      });

      if (response.statusCode == 200) {
        final result = loginModelsFromJson(response.body);

        if (result.status) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', result.token);
          await saveUserData(username: user.text);
          Get.offAllNamed(AppRoutes.bottomnav);
        } else {
          Get.snackbar("Failed", result.message);
        }
      }
    } catch (e) {
      Get.snackbar("Error", "$e");
    } finally {
      isLoading.value = false;
    }
  }
    Future<void> logout() async {
      
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _checkedLoginOnce = false;

    Get.offAllNamed(AppRoutes.loginapi);
  }
}