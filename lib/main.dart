import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'theme/wireframe_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laboratorio 8 - Multiplataforma',
      debugShowCheckedModeBanner: false,
      theme: buildWireframeTheme(),
      home: const LoginScreen(),
    );
  }
}
