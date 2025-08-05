import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/pages/homepage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dependencies.dart' as dep;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  final carController = Get.find<CarController>();
  await carController.getCar();
  await carController.getMake();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: Homepage(), debugShowCheckedModeBanner: false);
  }
}
