import 'package:flutter/material.dart';
import 'pages/home_page.dart';


//* *********************************************************** BANNER + BOUTON
void main() {
  runApp(const MyApp());
}

//* ****************************************** => STATELESS----WIDGET
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Exercice Banner'),
    );
  }
}


