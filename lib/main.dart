import 'package:flutter/material.dart';
import 'package:good_frequency_ui/sign_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Good Frequency',
      debugShowCheckedModeBanner: false,
      home: SignPage(),
    );
  }
}
