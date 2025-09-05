import 'package:flutter/material.dart';

class InputDemo extends StatefulWidget {
  const InputDemo({super.key});

  @override
  State<InputDemo> createState() => _InputDemoState();
}

class _InputDemoState extends State<InputDemo> {
  String message = "";
  final TextEditingController tcName = TextEditingController();

  @override
  void dispose() {
    tcName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // หมายเหตุ: ถ้าคุณตั้งใจใช้ฟอนต์ IndieFlower ให้สะกดให้ตรงกับที่ประกาศใน pubspec.yaml
        title: const Text(
          "Input Demo",
          style: TextStyle(fontFamily: 'IndieFlower'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: tcName, // ← สำคัญ!
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Enter your name',
                suffixIcon: IconButton(
                  onPressed: () {
                    tcName.clear();
                    // ถ้าอยากให้ข้อความแสดงผลถูกล้างด้วย:
                    // setState(() => message = "");
                  },
                  icon: const Icon(Icons.clear),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  message = tcName.text;
                });
              },
              child: const Text("Ok"),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(fontFamily: 'IndieFlower', fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
