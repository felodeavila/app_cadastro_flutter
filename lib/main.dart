import 'package:flutter/material.dart';
import 'screens/registration_screen.dart';
import 'screens/display_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App de Cadastro',
      initialRoute: '/',
      routes: {
        '/': (context) => RegistrationScreen(),
        '/display': (context) => DisplayScreen(),
      },
    );
  }
}