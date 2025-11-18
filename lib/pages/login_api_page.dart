import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/routes/routes.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/buttons.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/texfields.dart';
import '../controllers/login_api_controller.dart';

class LoginApiPage extends StatelessWidget {
  LoginApiPage({super.key});

  final controller = Get.find<LoginApiController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Login", style: TextStyle(color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),

              const Text(
                "Login to continue",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),

              MyTextField(label: "Username", textEditingController: controller.user),
              const SizedBox(height: 18),

              MyTextField(label: "Password", textEditingController: controller.pass),
              const SizedBox(height: 30),

              Obx(() {
                return CustomButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                          FocusScope.of(context).unfocus();
                          controller.loginAPI();
                        },
                  text: "",
                  child: controller.isLoading.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            color: Colors.white,
                          ),
                        )
                      : const Text("Login", style: TextStyle(fontSize: 17)),
                );
              }),

              const SizedBox(height: 18),

              CustomButton(
                onPressed: () => Get.toNamed(AppRoutes.register),
                text: "Create new account",
                textcolor: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
