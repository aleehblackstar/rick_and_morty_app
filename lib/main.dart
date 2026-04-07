import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/pages/home/home.page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Rick and Morty",
      debugShowCheckedModeBanner: false, // remove o banner de debug
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black, // fundo preto como no design
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomePage(),
    );
  }
}
