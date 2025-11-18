import 'package:pas_mobile_11_pplg_1_30/controllers/favorite_controller.dart';
import 'package:get/get.dart';

class FavoriteBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}