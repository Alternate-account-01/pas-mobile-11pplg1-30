import 'package:flutter/material.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/splashscreen_controller.dart';
import 'package:get/get.dart';

class SplashscreenPage extends StatelessWidget {
  SplashscreenPage({super.key});

  final SplashscreenController controller = Get.find<SplashscreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(child: Text("Splashing ...",style: TextStyle(fontSize: 20),))),
    );
  }
}
