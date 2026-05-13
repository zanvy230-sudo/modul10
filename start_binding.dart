import 'package:get/get.dart';
import 'package:flutter_crud_api/app/modules/start/controllers/start_controller.dart';

class StartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StartController>(() => StartController());
  }
}
