import 'package:get/get.dart';

class BottomNavController extends GetxController {
  var currentIndex = 0.obs;

  void changeTabIndex(int index) {
    if (index >= 0 && index <= 3) {
      currentIndex.value = index;
    }
  }

  String get currentPageTitle {
    switch (currentIndex.value) {
      case 0:
        return 'PRODUCTS';
      case 1:
        return 'FAVORITES';
      case 2:
        return 'PROFILE';
      default:
        return '';
    }
  }
}
