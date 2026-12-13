import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_with_rest_api_example/providers/auth_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/splash_page.dart';

late SharedPreferences sharedPreferences;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: MaterialApp(home: SplashPage()),
    );
  }
}
