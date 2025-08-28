import 'package:flutter/material.dart';
import 'package:sqf_lite/view/note_scrn/note_scrn.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.blueGrey,
          appBarTheme: AppBarTheme(color: Colors.transparent)),
      debugShowCheckedModeBanner: false,
      home: NoteScrn(),
    );
  }
}
