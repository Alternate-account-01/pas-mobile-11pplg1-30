import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/product_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/task_card.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites'), centerTitle: true),
      body: Obx(() {
        final completed = controller.completedTodos;
        if (completed.isEmpty) {
          return Center(
            child: Opacity(
              opacity: 0.6,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.bookmark_border, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No favorites yet', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: completed.length,
          itemBuilder: (context, index) {
            final item = completed[index];
            return Listthing(
              item: item,
              leading: Image.network(
                item.image,
                width: 40,
                errorBuilder: (c, e, s) => const Icon(Icons.sports_soccer),
              ),
              title: Text('${item.title}. ${item.price}'),
              subtitle: Text('Description: ${item.description}'),
            );
          },
        );
      }),
    );
  }
}
