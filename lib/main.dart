import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/global_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(const WeddingWindowApp());
}

class WeddingWindowApp extends StatelessWidget {
  const WeddingWindowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The Wedding Window',
      theme: AppTheme.lightTheme,
      initialRoute: AppPages.initial,
      initialBinding: GlobalBinding(),
      getPages: AppPages.pages,
    );
  }
}
