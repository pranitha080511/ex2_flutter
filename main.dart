import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyApp> {
  String value = "penguin";
  Color textBgColor = Colors.green;
  Color textColor = Colors.black;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Flutter_Exercise2"),
        ),
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              color: textBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 45,
                color: textColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => setState(() {
            value="meow";
            textBgColor=Colors.blue;
            textColor=Colors.white;
          }),
          child: const Icon(Icons.account_tree_rounded),
        ),
      ),
    );
  }
}

