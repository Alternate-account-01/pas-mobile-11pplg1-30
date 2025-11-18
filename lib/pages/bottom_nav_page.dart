import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/favorite_page.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/product_page.dart';
import '../controllers/bottom_nav_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/pages/profile_page.dart';


class BottomNavPage extends StatelessWidget {
  BottomNavPage({super.key});
  
  final BottomNavController controller = Get.put(BottomNavController());

  final List<Widget> pages = [
    ProductPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: const Text("Main Menu"),
          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.deepPurple),
                child: Text(
                  "Navigation",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Products"),
                onTap: () {
                  Navigator.pop(context);
                  controller.changeTabIndex(0);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text("Favorites"),
                onTap: () {
                  Navigator.pop(context);
                  controller.changeTabIndex(1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.sports_soccer),
                title: const Text("Profile"),
                onTap: () {
                  Navigator.pop(context);
                  controller.changeTabIndex(2);
                },
              ),
            ],
          ),
        ),
        backgroundColor: Colors.grey[100],
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTabIndex,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey[600],
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "PRODUCTS"),
            BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "FAVORITES"),
            BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: "PROFILE"),
          ],
        ),
      ),
    );
  }
}
