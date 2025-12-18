import 'package:flutter/material.dart';
import 'login_register_page.dart';
import 'admin_home.dart';
import 'client_home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginRegisterPage(),
        '/admin': (context) => AdminHome(),
        '/client': (context) => ClientHome(),
      },
    );
  }
}
