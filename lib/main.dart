import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class FunctionCalculator {
  double calculate(double x) {
    return 8 * x * x - 9 * x;
  }
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Function Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: "KN-31: Makaruk Bohdan last Flutter App"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final FunctionCalculator _calculator = FunctionCalculator();
  int _counter = 0;
  final int _step = 6;
  double? _result;

  void _incrementCounter() {
    setState(() {
      _counter += _step;
      _result = _calculator.calculate(_counter.toDouble());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Натисніть на кнопку, щоб збільшити лічильник.',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            if (_result != null) ...[
              const SizedBox(height: 20),
              Text(
                'f($_counter) = 8*$_counter² - 9*$_counter = ${_result!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.camera_alt_outlined),
      ),
    );
  }
}