import 'package:pas_mobile_11_pplg_1_30/controllers/bottom_nav_controller.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/favorite_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/login_api_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/product_controller.dart';

class BottomNavBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<LoginApiController>(() => LoginApiController());
    Get.lazyPut<FavoriteController>(() => FavoriteController());
    Get.lazyPut<ProductController>(() => ProductController());
    
  }
}