import 'package:flutter/material.dart';
import 'pages/login.dart';
import 'pages/signup.dart';
import 'pages/home.dart';

void main() {
  runApp(MyApp()); // ✅ No const
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(), // ✅ works if login.dart exists
        '/signup': (context) => SignupPage(), // ✅ works if signup.dart exists
        '/home': (context) => HomePage(),
      },
    );
  }
}
