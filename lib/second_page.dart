import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String text;

  SecondPage({required this.text});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red.shade900,
          title: Text(
            "الصفحة الثانية",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Center(
          child: Text(
            "النص الممرّر هو:\n$text",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
