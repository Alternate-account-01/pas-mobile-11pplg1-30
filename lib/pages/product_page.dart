import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/product_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/task_card.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.products.isEmpty) {
          return const Center(
            child: Text("No data found", style: TextStyle(fontSize: 18)),
          );
        }

        final items = controller.products;

        return RefreshIndicator(
          onRefresh: () => controller.fetchProducts(),
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return Obx(() {
                return ProductCard(
                  product: item,
                  isFavorite: controller.isFavorite(item.id),
                  onToggleFavorite: () => controller.toggleFavorite(item),
                  showDelete: false,
                );
              });
            },
          ),
        );
      }),
    );
  }
}
