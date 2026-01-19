import 'package:flutter/material.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  final TextEditingController a = TextEditingController();
  String b = '';
  final TextEditingController pass = TextEditingController();
  String pas2 = '';
  void showtext() {
    setState(() {
      b = a.text;
      pas2 = pass.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Login Page", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(20, 200, 20, 20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(20, 20, 10, 20),
              child: Text(
                'Enter the name and Password',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(5, 20, 10, 20),
              child: TextField(
                controller: a,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'User Name',
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(5, 20, 10, 20),
              child: TextField(
                controller: pass,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Password',
                ),
              ),
            ),
            Container(
              height: 100,
              width: 150,
              padding: EdgeInsets.fromLTRB(5, 20, 10, 20),
              child: ElevatedButton(
                onPressed: showtext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.white,
                ),
                child: Text('Submit'),
              ),
            ),
            Text('hello $b'),
            Text('Password is $pas2'),
          ],
        ),
      ),
    );
  }
}
