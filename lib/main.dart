import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trial_a/providers/auth_provider.dart';
import 'package:trial_a/providers/note_provider.dart';
import 'package:trial_a/screens/signup_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => NoteProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignupPage(),
      ),
    );
  }
}
