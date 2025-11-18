import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/register_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/routes/routes.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/buttons.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/texfields.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final RegisterController controller = Get.find<RegisterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Register", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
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
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),

              const Text(
                "Fill the form below",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 26),

              MyTextField(label: "Username", textEditingController: controller.user),
              const SizedBox(height: 18),

              MyTextField(label: "Password", textEditingController: controller.pass),
              const SizedBox(height: 18),

              MyTextField(label: "Full Name", textEditingController: controller.fullname),
              const SizedBox(height: 18),

              MyTextField(label: "Email", textEditingController: controller.email),
              const SizedBox(height: 30),

              Obx(() {
                return CustomButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                          FocusScope.of(context).unfocus();
                          controller.register();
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
                      : const Text("Sign Up", style: TextStyle(fontSize: 17)),
                );
              }),

              const SizedBox(height: 18),

              CustomButton(
                onPressed: () => Get.toNamed(AppRoutes.loginapi),
                text: "Back to Login",
                textcolor: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
