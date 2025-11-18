import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:pas_mobile_11_pplg_1_30/models/product.dart';


class ProductController extends GetxController {
  var isLoading = false.obs;
  var products = <TripiTropi>[].obs;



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

  
    void toggleFavorite(TripiTropi product) {
    final index = products.indexOf(product);
    if (index != -1) {
      products[index].isDone = !products[index].isDone;
      products.refresh(); 
    }
  }

  List<TripiTropi> get favoriteProducts =>
      products.where((product) => product.isDone).toList();
}
