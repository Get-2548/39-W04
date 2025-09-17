import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: CounterResetPage()));
}

class CounterResetPage extends StatefulWidget {
  const CounterResetPage({super.key});

  @override
  State<CounterResetPage> createState() => _CounterResetPageState();
}

class _CounterResetPageState extends State<CounterResetPage> {
  int count = 0;

  void _increment() {
    setState(() {
      count++;
    });
  }

  void _reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter with Reset')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $count'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _increment,
              child: const Text('Increase'),
            ),
            ElevatedButton(onPressed: _reset, child: const Text('Reset')),
          ],
        ),
      ),
    );
  }
}
