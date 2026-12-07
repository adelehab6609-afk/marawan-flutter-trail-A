import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/providers/auth_provider.dart';
import 'package:trial_a/screens/notes_page.dart';
import 'package:trial_a/screens/signup_page.dart';
import 'package:trial_a/widgets/custom_text_field.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.login),
            Text("Notes App"),

            CustomTextField(
              controller: emailController,
              label: "Email",
              hint: "mohamed1@gmail.com",
              prefixIcon: Icons.email,
              validator: (value) {
                if (value == null ||
                    value.isEmpty ||
                    !value.contains("@gmail.com")) {
                  return "Check your Email";
                } else {
                  return null;
                }
              },
            ),

            CustomTextField(
              controller: passwordController,
              label: "Password",
              hint: "12345678",
              prefixIcon: Icons.lock,
              validator: (value) {
                if (value == null || value.isEmpty || value.length < 8) {
                  return "Check your Password";
                } else {
                  return null;
                }
              },
            ),

            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final bool success = await provider.loginProvider(
                    email: emailController.text,
                    password: passwordController.text,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(provider.auth?.message ?? "Try Again"),
                    ),
                  );

                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => NotesPage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),

            Row(
              mainAxisSize: .min,
              children: [
                Text("Don't have an Account? "),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupPage()),
                    );
                  },
                  child: Text("Sign Up"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
