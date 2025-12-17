import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //"debug"
      title: 'Code Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CodeLabPage(),
    );
  }
}

class CodeLabPage extends StatelessWidget {
  const CodeLabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          // colum xep cac widget theo chieu doc
          children: [
            // Ảnh
            Image.network(
              "https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg",
              fit: BoxFit.cover, // cat anh theo chieu ---
            ),

            // Phần tiêu đề + rating
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                // tiêu đề + địa điểm (trái) / icon : sao + số 41 (phải).
                children: [
                  Expanded(
                    // pahn chu chiem kg
                    child: Column(
                      // trai (tieu de + subtile : mau xam)
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Oeschinen Lake Campground",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Kandersteg, Switzerland",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  // phan icon
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.red),
                      SizedBox(width: 4),
                      Text("41"),
                    ],
                  ),
                ],
              ),
            ),

            //  CALL | ROUTE | SHARE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                // sep xwp 3 gt theo hang ngang
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly, // chia khoảng cach deu
                children: const [
                  _ActionButton(icon: Icons.call, label: "CALL"),
                  _ActionButton(icon: Icons.near_me, label: "ROUTE"),
                  _ActionButton(icon: Icons.share, label: "SHARE"),
                ],
              ),
            ),

            // Mô tả
            const Padding(
              // tao khoang cach
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. "
                "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
                "A gondola ride from Kandersteg, followed by a half-hour walk through pastures "
                "and pine forest, leads you to the lake, which warms to 20 degrees Celsius in "
                "the summer. Activities enjoyed here include rowing, and riding the summer toboggan run.",
                softWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget con để tái sử dụng cho 3 nút CALL | ROUTE | SHARE
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }
}
