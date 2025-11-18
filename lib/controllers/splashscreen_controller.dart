import 'package:pas_mobile_11_pplg_1_30/routes/routes.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {

@override
  void onInit() {
    super.onInit();
    checkLogin();
  }

checkLogin()async{
  
  final prefs = await SharedPreferences.getInstance();
  final savedUser = prefs.getString('username');
  await Future.delayed(Duration(seconds: 5));
  if(savedUser != null){
      Get.offAllNamed(AppRoutes.bottomnav);
    
  }else{
      Get.offAllNamed(AppRoutes.loginapi);
  }
}

}