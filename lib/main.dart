import 'package:flutter/material.dart';
import 'second_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الصفحة الأولى")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // الحقل الأول
            TextField(
              controller: text1,
              decoration: InputDecoration(
                labelText: "الحقل الأول",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // الحقل الثاني
            TextField(
              controller: text2,
              decoration: InputDecoration(
                labelText: "الحقل الثاني",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // زر النسخ من الأول للثاني
            ElevatedButton(
              onPressed: () {
                setState(() {
                  text2.text = text1.text;
                });
              },
              child: Text("نسخ النص"),
            ),

            SizedBox(height: 20),

            // زر الانتقال مع تمرير متغير
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      value: text1.text,
                    ),
                  ),
                );
              },
              child: Text("الانتقال للصفحة الثانية"),
            ),
          ],
        ),
      ),
    );
  }
}