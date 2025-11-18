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

        // show only active (isDone == false) items
        final tableData = controller.activeTodos;

        return RefreshIndicator(
          onRefresh: () {
            return controller.fetchProducts();
          },
          child: ListView.builder(
            itemCount: tableData.length,
            itemBuilder: (context, index) {
              final team = tableData[index];
              return Listthing(
                item: team,
                leading: Image.network(
                  team.image,
                  width: 40,
                  errorBuilder: (c, e, s) => const Icon(Icons.sports_soccer),
                ),
                title: Text("${team.title}. ${team.price}"),
                subtitle: Text(
                  "Description:${team.description}",
                ),
              );
            },
          ),
        );
      }),
    );
  }
}