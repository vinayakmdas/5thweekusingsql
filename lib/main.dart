import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:getstudent/homescreen.dart';

 main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      debugShowCheckedModeBanner: false,
  theme: ThemeData(primarySwatch: Colors.green),
      home: Homescreen(),

    );
  }
}