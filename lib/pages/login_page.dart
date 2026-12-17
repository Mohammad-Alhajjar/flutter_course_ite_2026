import 'package:bloc_session_2/blocs/auth_bloc/auth_bloc.dart';
import 'package:bloc_session_2/core/resources/app_colors.dart';
import 'package:bloc_session_2/core/resources/app_strings.dart';
import 'package:bloc_session_2/models/login_model.dart';
import 'package:bloc_session_2/pages/doctors_page.dart';
import 'package:bloc_session_2/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => DoctorsPage()),
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.failureMessage,
                  style: TextStyle(color: AppColors.whiteColor),
                ),
                backgroundColor: AppColors.failureColor,
              ),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AuthTextField(
                  textFieldController: email,
                  textFieldLabel: AppStrings.email,
                ),
                SizedBox(height: 10),
                AuthTextField(
                  textFieldController: password,
                  textFieldLabel: AppStrings.password,
                ),
                SizedBox(height: 30),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    // if (state is AuthLoading) {
                    //   return Center(child: CircularProgressIndicator());
                    // } else {
                    //   return ElevatedButton(
                    //     onPressed: () async {
                    //       context.read<AuthBloc>().add(
                    //         LoginEvent(
                    //           loginInfo: LoginModel(
                    //             email: email.text,
                    //             password: password.text,
                    //           ),
                    //         ),
                    //       );
                    //     },
                    //     child: Text("Login"),
                    //   );
                    // }
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (state is AuthLoading)
                            ? Colors.grey
                            : Colors.blue,
                      ),
                      onPressed: (state is AuthLoading)
                          ? null
                          : () async {
                              context.read<AuthBloc>().add(
                                LoginEvent(
                                  loginInfo: LoginModel(
                                    email: email.text,
                                    password: password.text,
                                  ),
                                ),
                              );
                            },
                      child: Text(AppStrings.login),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
