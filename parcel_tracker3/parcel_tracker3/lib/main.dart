import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parcel_tracker3/controller/location_controller.dart';
import 'package:parcel_tracker3/homepage.dart';
import 'package:parcel_tracker3/pages/map_screen.dart';
import 'package:parcel_tracker3/pages/order_tracking_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    Get.put(LocationController());
    return const GetMaterialApp(
      title: 'Flutter Demo',
      home: MapScreen(),
    );
  }
}
