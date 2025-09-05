import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  // State variables
  // String massage = 'Hello World';
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My app",
          style: TextStyle(color: Colors.white),
        ), // Title top of window app
        backgroundColor: Color.fromARGB(255, 0, 0, 255),
      ),
      body: Center(
        child: Text(
          "Count = $count",
          style: TextStyle(fontSize: 22, color: Colors.pink[700]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // debugPrint('test'); // show result in debug
          setState(() {
            // massage = (massage == 'Hello World') ? "Hello me" : "Hello World";
            // if (massage == "Hello World") {
            //   massage = 'Hello me';
            // } else {
            //   massage = "Hello World";
            // }
            count++;
          });
        },
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ), // Write on button and add Icon
      ),
    );
  }
}
