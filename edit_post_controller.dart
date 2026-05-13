import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter_crud_api/app/services/post_api.dart';
import 'package:flutter_crud_api/app/data/post_model.dart';
import 'package:flutter_crud_api/app/utils/routes.dart';

class EditPostController extends GetxController {
  PostModel? postModel;
  final Map<String, dynamic> argsData = Get.arguments;
  RxBool isLoading = false.obs;
  RxBool isLoadingCreatePost = false.obs;
  TextEditingController titleC = TextEditingController();
  TextEditingController contentC = TextEditingController();

  @override
  void onClose() {
    titleC.dispose();
    contentC.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    titleC.text = argsData["title"];
    contentC.text = argsData["content"];
  }

  Future<void> editPost() async {
    update();
    postModel = await PostApi().editPostAPI(
      titleC.text,
      contentC.text,
      argsData["id"],
    );
    if (postModel!.statusCode == 200) {
      update();
      Get.offAndToNamed(Routes.HOME);
    } else if (postModel!.statusCode == 404) {
      update();
    }
  }
}
