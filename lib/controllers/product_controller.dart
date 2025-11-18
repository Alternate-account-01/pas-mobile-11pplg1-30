import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11_pplg_1_30/database/database_helper.dart';
import 'package:pas_mobile_11_pplg_1_30/models/product.dart';
import 'package:pas_mobile_11_pplg_1_30/widgets/custom_snackbar.dart';


class ProductController extends GetxController {
  var isLoading = false.obs;
  var products = <TripiTropi>[].obs; // `Welcome` is your model name
  final DBHelper _dbHelper = DBHelper();


  List<TripiTropi> get activeTodos => products.where((t) => !t.isDone).toList();
  List<TripiTropi> get completedTodos => products.where((t) => t.isDone).toList();

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  fetchProducts() async {
    const url = "https://fakestoreapi.com/products";

    try {
      isLoading.value = true;

      final response = await http.get(Uri.parse(url));
      print("status code: ${response.statusCode}");
      // print("json result: ${response.body}"); // optional debug

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        products.assignAll(data.map((e) => TripiTropi.fromJson(e)).toList());
      } else {
        Get.snackbar("Failed", "Failed loading character data");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    isLoading.value = false;
  }

  
  Future<void> toggleDone(TripiTropi products, bool? value) async {
    final updated = TripiTropi(
        id: products.id,
        title: products.title,
        price: products.price,
        description: products.description,
        category: products.category,
        image: products.image,
        rating: products.rating,
        isDone: value ?? false,
    );

    if (products.id != null) {
      await _dbHelper.updatething(products.id!, updated);
      await fetchProducts();
    }

    if (value == true) {
      CustomSnackbar.show(
        "Completed",
        "You completed a task, very nice",
        bgColor: Colors.green,
      );
    } else {
      CustomSnackbar.show(
        "Undone",
        "You un-did it",
        bgColor: Colors.orange,
      );
    }
  }
}