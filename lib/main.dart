import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CombineTextPage(),
    );
  }
}

class CombineTextPage extends StatefulWidget {
  const CombineTextPage({super.key});

  @override
  State<CombineTextPage> createState() => _CombineTextPageState();
}

class _CombineTextPageState extends State<CombineTextPage> {
  final TextEditingController input1 = TextEditingController();
  final TextEditingController input2 = TextEditingController();
  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Penjumlahan Angka")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: input1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Angka 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: input2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Angka 2",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int a = int.tryParse(input1.text) ?? 0;
                  int b = int.tryParse(input2.text) ?? 0;
                  result = (a + b).toString();
                });
              },
              child: const Text("Hitung"),
            ),
            const SizedBox(height: 16),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}