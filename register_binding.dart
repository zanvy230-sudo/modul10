// lib/app/modules/register/bindings/register_binding.dart
import 'package:get/get.dart';
import 'package:flutter_crud_api/app/modules/register/controllers/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(() => RegisterController());
  }
}
