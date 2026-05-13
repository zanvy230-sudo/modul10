import 'package:get_storage/get_storage.dart';

class SharedApi {
  String imageUrl = "http://flutter-api-mu.vercel.app/api/";
  String baseUrl = "http://flutter-api-mu.vercel.app/api/";

  Map<String, String> getToken() {
    final box = GetStorage();
    String? token = box.read("token");
    if (token != null) {
      return {"Authorization": "Bearer " + token};
    }
    return {"Authorization": "Bearer " + "BadToken"};
  }
}
