import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iroid_machine_test/services/api_services.dart';
import 'controllers/designer_controller.dart';
import 'controllers/product_controller.dart';
import 'screens/designer_profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ApiService());
  Get.put(DesignerController());
  Get.put(ProductController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fashion Store',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const DesignerProfileScreen(),
    );
  }
}
