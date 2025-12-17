import 'package:flutter/material.dart';
import 'dart:math'; // để random màu

class MyCourses extends StatelessWidget {
  const MyCourses({super.key});

  // list màu
  final List<Color> colors = const [
    Colors.blue,
    Colors.redAccent,
    Colors.deepPurple,
    Colors.green,
    Colors.orange,
    Colors.pink,
    Colors.teal,
    Colors.indigo,
    Colors.brown,
    Colors.blueGrey,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: List.generate(10, (index) {
          return block1(
            "Lập Trình Flutter Nhóm - ${index + 1}", // Tiêu đề thay đổi theo index
            "2025-2026.1.TIN4403.${index + 1}".padLeft(3, '0'), // mã lớp
            "${50 + index} học viên", // số học viên
            colors[Random().nextInt(colors.length)], // màu random
          );
        }),
      ),
    );
  }

  // -------------------------
  // Block1: 1 ô lớp học
  Widget block1(String title, String code, String students, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              block2(title), // tiêu đề + ba chấm
              const SizedBox(height: 6),
              block3(code), // mã lớp
              const Spacer(),
              block4(students), // số học viên
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------
  // block2: Tiêu đề + ba chấm ngang
  Widget block2(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white,
            ),
            softWrap: true,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Icon(Icons.more_horiz, color: Colors.white),
      ],
    );
  }

  // -------------------------
  // block3: Mã lớp
  Widget block3(String code) {
    return Text(
      code,
      style: const TextStyle(color: Colors.white70, fontSize: 13),
    );
  }

  // -------------------------
  // block4: Số học viên
  Widget block4(String students) {
    return Text(
      students,
      style: const TextStyle(color: Colors.white, fontSize: 14),
    );
  }
}
