import 'package:flutter/material.dart';
import 'package:task3/second_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
      theme: ThemeData(
        primaryColor: Colors.red.shade900,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red.shade900,
          primary: Colors.red.shade900,
          secondary: Colors.amber.shade600,
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(
          "مثال للتطبيق تمرير النصوص",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // الحقل الأول
            TextField(
              controller: firstController,
              decoration: InputDecoration(
                labelText: "الحقل الأول",
                labelStyle: TextStyle(color: Colors.red.shade900),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red.shade900, width: 2),
                ),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),


            TextField(
              controller: secondController,
              decoration: InputDecoration(
                labelText: "الحقل الثاني",
                labelStyle: TextStyle(color: Colors.red.shade900),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red.shade900, width: 2),
                ),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),


            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                setState(() {
                  secondController.text = firstController.text;
                });
              },
              child: Text(
                "انسخ النص إلى الحقل الثاني",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),

            SizedBox(height: 20),


            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SecondPage(text: firstController.text),
                  ),
                );
              },
              child: Text(
                "انتقال لصفحة ثانية",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
