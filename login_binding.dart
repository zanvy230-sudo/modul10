// lib/app/modules/login/bindings/login_binding.dart
import 'package:get/get.dart';
import 'package:flutter_crud_api/app/modules/login/controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}