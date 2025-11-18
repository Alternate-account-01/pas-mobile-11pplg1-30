import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/product_controller.dart';

class ProductBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
  }
}