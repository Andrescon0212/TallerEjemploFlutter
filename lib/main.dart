import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ColorAnimationPage(),
    );
  }
}

class ColorAnimationPage extends StatefulWidget {
  const ColorAnimationPage({super.key});

  @override
  State<ColorAnimationPage> createState() => _ColorAnimationPageState();
}

class _ColorAnimationPageState extends State<ColorAnimationPage> {
  Color _containerColor = Colors.blue;

  void _changeColor() {
    setState(() {
      _containerColor =
          _containerColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplo 1: Cambiar Color")),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(seconds: 1),
          width: 200,
          height: 200,
          color: _containerColor,
          curve: Curves.easeInOut,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _changeColor,
        child: const Icon(Icons.color_lens),
      ),
    );
  }
}
