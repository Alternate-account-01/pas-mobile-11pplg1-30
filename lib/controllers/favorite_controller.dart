import 'package:get/get.dart';
import 'package:pas_mobile_11_pplg_1_30/database/database_helper.dart';

class FavoriteController extends GetxController {
  var favorites = <Map<String, dynamic>>[].obs;
  final _db = DBHelper();

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final data = await _db.getBookmarks();
    favorites.assignAll(data);
  }

  bool isFavorite(int id) {
    return favorites.any((fav) => fav["id"] == id);
  }

  Future<void> toggleFavorite(Map<String, dynamic> item) async {
    final id = item["id"];

    if (isFavorite(id)) {
      await _db.deleteBookmark(id);
      favorites.removeWhere((fav) => fav["id"] == id);
    } else {
      final newItem = {
        "id": item["id"],
        "title": item["title"],
        "price": item["price"],
        "description": item["description"] ?? "",
        "category": item["category"],
        "image": item["image"],
      };

      await _db.addBookmark(newItem);
      favorites.add(newItem);
    }
    favorites.refresh();
  }
}
