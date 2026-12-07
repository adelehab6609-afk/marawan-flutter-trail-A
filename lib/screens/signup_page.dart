import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/providers/auth_provider.dart';
import 'package:trial_a/screens/login_page.dart';
import 'package:trial_a/widgets/custom_text_field.dart';

class SignupPage extends StatelessWidget {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  SignupPage({super.key});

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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Create Account"),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                controller: nameController,
                label: "Name",
                hint: "Mohamed Ahmed",
                prefixIcon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Check your Name";
                  } else {
                    return null;
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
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
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
                controller: phoneController,
                label: "Phone",
                hint: "01122334455",
                prefixIcon: Icons.phone,
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value.length > 11 ||
                      value.length < 11) {
                    return "Check your Phone";
                  } else {
                    return null;
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomTextField(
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
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final bool success = await provider.signUpProvider(
                      name: nameController.text,
                      phone: phoneController.text,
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
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  }
                },
                child: Text("Sign Up"),
              ),
            ),

            Row(
              mainAxisSize: .min,
              children: [
                Text("Already have an Account? "),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
