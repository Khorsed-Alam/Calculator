import 'package:flutter/material.dart';

import 'Screen/Calculator.dart';

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',

      initialRoute: '/',
      routes: {
        '/':(context)=>Calculator(),
      },
    );
  }
}
