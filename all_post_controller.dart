import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_crud_api/app/services/post_api.dart';
import 'package:flutter_crud_api/app/data/post_model.dart';

class AllPostController extends GetxController {
  PostListModel? posts;
  final box = GetStorage();
  bool homeScreen = false;

  Future<void> loadPost() async {
    homeScreen = false;
    update();
    posts = await PostApi().loadPostAPI();
    update();
    if (posts?.status == 200) {
      // Success
    } else if (posts!.status == 204) {
      print("Empty");
    } else if (posts!.status == 404) {
      homeScreen = true;
      update();
    } else if (posts!.status == 401) {
      // Unauthorized
    } else {
      print("something wrong 400");
    }
  }
}
