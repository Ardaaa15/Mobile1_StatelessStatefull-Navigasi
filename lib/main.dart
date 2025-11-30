import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Stateless vs Stateful',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

/// Halaman utama untuk memilih demo
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StatelessDemo()),
                );
              },
              child: const Text("Demo StatelessWidget"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StatefulDemo()),
                );
              },
              child: const Text("Demo StatefulWidget"),
            ),
          ],
        ),
      ),
    );
  }
}

/// ====================
/// StatelessWidget
/// ====================
class StatelessDemo extends StatelessWidget {
  const StatelessDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final Color randomColor =
        Colors.primaries[Random().nextInt(Colors.primaries.length)];

    return Scaffold(
      appBar: AppBar(title: const Text("StatelessWidget Demo")),
      body: Container(
        color: randomColor,
        child: Center(
          child: ElevatedButton(
            onPressed: () {
              debugPrint("Tombol ditekan, tapi warna tidak berubah!");
            },
            child: const Text("Tekan untuk Ubah Warna"),
          ),
        ),
      ),
    );
  }
}

/// ====================
/// StatefulWidget
/// ====================
class StatefulDemo extends StatefulWidget {
  const StatefulDemo({super.key});

  @override
  State<StatefulDemo> createState() => _StatefulDemoState();
}

class _StatefulDemoState extends State<StatefulDemo> {
  Color _backgroundColor = Colors.white;

  void _changeColor() {
    setState(() {
      _backgroundColor =
          Colors.primaries[Random().nextInt(Colors.primaries.length)];
    });
    debugPrint("Warna berubah menjadi $_backgroundColor");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("StatefulWidget Demo")),
      body: Container(
        color: _backgroundColor,
        child: Center(
          child: ElevatedButton(
            onPressed: _changeColor,
            child: const Text("Tekan untuk Ubah Warna"),
          ),
        ),
      ),
    );
  }
}
