import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/controllers/favorite_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/models/product.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/task_card.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final favorite = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (favorite.favorites.isEmpty) {
          return Center(
            child: Opacity(
              opacity: 0.6,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No favorites yet', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: favorite.favorites.length,
          itemBuilder: (context, index) {
            final map = favorite.favorites[index];

            final item = TripiTropi(
              id: map["id"],
              title: map["title"],
              price: map["price"],
              description: map["description"] ?? "",
              category: Category.ELECTRONICS,
              image: map["image"],
              rating: Rating(rate: 0, count: 0),
            );

            return ProductCard(
              product: item,
              isFavorite: true, 
              showDelete: true,
              onToggleFavorite: () => favorite.toggleFavorite(map),
            );
          },
        );
      }),
    );
  }
}
