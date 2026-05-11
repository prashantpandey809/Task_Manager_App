import 'package:flutter/material.dart';
import '../services/auth_services.dart';
import '../widgets/customs_button.dart';
import '../widgets/custom_textfield.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: emailController,
              hint: "Email",
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: passwordController,
              hint: "Password",
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Signup",
              onPressed: () async {
                await authService.signup(
                  emailController.text,
                  passwordController.text,
                );

                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}