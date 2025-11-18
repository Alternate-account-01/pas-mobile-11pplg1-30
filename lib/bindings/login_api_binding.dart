import 'package:pas_mobile_11_pplg_1_30/controllers/login_api_controller.dart';
import 'package:get/get.dart';

class LoginApiBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<LoginApiController>(() => LoginApiController());
  }
}