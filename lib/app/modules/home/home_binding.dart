import 'package:get/get.dart';

import '../../services/api_client.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(Get.find<ApiClient>()),
    );
  }
}
