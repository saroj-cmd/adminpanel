import 'package:get/get.dart';

import '../../services/api_client.dart';
import 'post_wedding_lead_controller.dart';

class PostWeddingLeadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PostWeddingLeadController>(
      () => PostWeddingLeadController(Get.find<ApiClient>()),
    );
  }
}

