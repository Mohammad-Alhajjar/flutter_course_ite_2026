import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_with_rest_api_example/providers/auth_provider.dart';

import '../models/request_models/login_model.dart';
import '../services/auth_service.dart';
import 'doctors_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: email,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: password,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  await context.read<AuthProvider>().login(
                    loginInfo: LoginModel(
                      email: email.text,
                      password: password.text,
                    ),
                  );
                  bool isLogged = context.watch<AuthProvider>().isLogged;
                  if (isLogged) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => DoctorsPage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          context.watch<AuthProvider>().errorMessage,
                        ),
                      ),
                    );
                  }
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
