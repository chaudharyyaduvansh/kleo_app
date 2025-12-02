import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:kleo/View/home_view.dart';
import 'package:kleo/tools/engine/appengine.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static AppEngine appEngine = AppEngine();

  @override
  Widget build(BuildContext context) {
    appEngine = AppEngine();
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white)
      ),
      home: HomeViewScreen(),
    );
  }
}
