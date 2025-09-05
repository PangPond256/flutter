import 'package:flutter/material.dart';

class Basic extends StatelessWidget {
  const Basic({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My app",
          style: TextStyle(color: Colors.white),
        ), // Title top of window app
        backgroundColor: Color.fromARGB(255, 0, 0, 255),
      ), // can use rgb color
      // body: Text(
      //   'Hello World',
      //   style: TextStyle(fontSize: 22, color: Colors.blue[700]), // body of app
      // ),
      body: Center(
        child: Text(
          'Hello friends',
          style: TextStyle(fontSize: 22, color: Colors.pink[700]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: null,
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ), // Write on button and add Icon
      ),
    );
  }
}
