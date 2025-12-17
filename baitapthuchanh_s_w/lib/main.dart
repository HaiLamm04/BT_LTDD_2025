import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const ColorChangerApp());
}

class ColorChangerApp extends StatelessWidget {
  const ColorChangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Đổi màu nền',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const ColorChangerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  Color backgroundColor = Colors.purple;
  String colorName = "Tím";

  final Map<Color, String> colorMap = {
    Colors.purple: "Tím",
    Colors.red: "Đỏ",
    Colors.blue: "Xanh dương",
    Colors.green: "Xanh lá",
    Colors.orange: "Cam",
    Colors.yellow: "Vàng",
    Colors.pink: "Hồng",
    Colors.teal: "Xanh ngọc",
    Colors.brown: "Nâu",
    Colors.grey: "Xám",
  };

  void changeColor() {
    final random = Random();
    final colors = colorMap.keys.toList();
    final newColor = colors[random.nextInt(colors.length)];

    setState(() {
      backgroundColor = newColor;
      colorName = colorMap[newColor]!;
    });
  }

  void resetColor() {
    setState(() {
      backgroundColor = Colors.purple;
      colorName = "Tím";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(" Đổi màu nền"), centerTitle: true),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: backgroundColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Màu hiện tại",
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                colorName,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: changeColor,
                    icon: const Icon(Icons.color_lens),
                    label: const Text("Đổi màu"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    onPressed: resetColor,
                    icon: const Icon(Icons.refresh),
                    label: const Text("Đặt lại"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
