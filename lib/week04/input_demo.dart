import 'package:flutter/material.dart';

class InputDemo extends StatefulWidget {
  const InputDemo({super.key});

  @override
  State<InputDemo> createState() => _InputDemoState();
}

class _InputDemoState extends State<InputDemo> {
  String message = "";
  TextEditingController tcName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Demo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: tcName,
              decoration: const InputDecoration(hintText: "Enter your name"),
              
              // ถ้าอยากให้พิมพ์แล้วแสดงเลย (ไม่ต้องกดปุ่ม) ให้ใช้ onChanged:
              // onChanged: (txt) {
              //   setState(() {
              //     message = txt;
              //   });
              // },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  message = tcName.text;
                });
              },
              child: const Text("Submit"),
            ),
            const SizedBox(height: 16),
            Text(message),
          ],
        ),
      ),
    );
  }
}
