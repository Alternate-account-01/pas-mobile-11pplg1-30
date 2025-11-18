import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/bindings/bottom_nav_binding.dart';
import 'package:pas_mobile_11_pplg_1_30/bindings/login_api_binding.dart';
import 'package:pas_mobile_11_pplg_1_30/bindings/register_binding.dart';
import 'package:pas_mobile_11_pplg_1_30/bindings/splashscreen_binding.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/bottom_nav_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/favorite_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/product_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/profile_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/register_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/splashscreen_page.dart';
import 'package:pas_mobile_11_pplg_1_30/routes/routes.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/login_api_page.dart';


class AppPage{
  static final pages = [
    GetPage(
      name: AppRoutes.loginapi,
      page: () => LoginApiPage(),
      binding: LoginApiBinding(),
    ),
    GetPage(
      name: AppRoutes.splashscreen,
      page: () => SplashscreenPage(),
      binding: SplashscreenBinding(),
    ),
    GetPage(
      name: AppRoutes.product,
      page: () => ProductPage(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: AppRoutes.favorite,
      page: () => FavoritePage(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfilePage(),
      binding: LoginApiBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomnav,
      page: () => BottomNavPage(),
      binding: BottomNavBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
  ];
}