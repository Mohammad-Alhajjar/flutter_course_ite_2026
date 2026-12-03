import 'package:flutter/material.dart';
import 'package:rest_api_final_v2/pages/doctors_page.dart';
import 'package:rest_api_final_v2/pages/login_page.dart';
import 'package:rest_api_final_v2/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences storage;

void main(List<String> args) async {
  storage = await SharedPreferences.getInstance();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // storage.remove("token");
    return MaterialApp(
      home: storage.getString("token") == null ? LoginPage() : DoctorsPage(),
    );
  }
}
