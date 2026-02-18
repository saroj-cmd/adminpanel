import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../services/api_client.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Dio>(
      () => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      ),
      fenix: true,
    );

    Get.lazyPut<ApiClient>(
      () => ApiClient(Get.find<Dio>()),
      fenix: true,
    );
  }
}

