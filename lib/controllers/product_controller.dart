import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11_pplg_1_30/controllers/favorite_controller.dart';
import 'package:pas_mobile_11_pplg_1_30/models/product.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/custom_snackbar.dart';

class ProductController extends GetxController {
  var isLoading = false.obs;
  var products = <TripiTropi>[].obs;

  bool isFavorite(int id) {
    return favorite.isFavorite(id);
  }

  final favorite = Get.find<FavoriteController>();

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    const url = "https://fakestoreapi.com/products";

    try {
      isLoading(true);

      final response = await http.get(Uri.parse(url));
      print("status code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        products.assignAll(data.map((e) => TripiTropi.fromJson(e)).toList());
      } else {
        CustomSnackbar.show(
          "Failed",
          "Failed loading product data",
          bgColor: Colors.red,
        );
      }
    } catch (e) {
      CustomSnackbar.show("Error", e.toString(), bgColor: Colors.red);
    } finally {
      isLoading(false);
    }
  }

  Map<String, dynamic> toMap(TripiTropi product) {
    return {
      "id": product.id,
      "title": product.title,
      "price": product.price,
      "category": product.category.toString(),
      "image": product.image,
    };
  }

  Future<void> toggleFavorite(TripiTropi product) async {
    try {
      final itemMap = toMap(product);
      await favorite.toggleFavorite(itemMap);

      await favorite.loadFavorites();

      if (favorite.isFavorite(product.id)) {
        CustomSnackbar.show(
          'Success',
          'Added to favorite',
          bgColor: Colors.green,
        );
      } else {
        CustomSnackbar.show('Info', 'Favorite removed', bgColor: const Color.fromARGB(255, 255, 0, 0));
      }
    } catch (e) {
      CustomSnackbar.show(
        'Error',
        'Failed toggling favorite: $e',
        bgColor: Colors.red,
      );
      print("Error toggleFavorite: $e");
    }
  }
}
