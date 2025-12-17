import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // màu nền cho trang page
      body: Padding(
        padding: const EdgeInsets.all(20.0), // căn lề 20px xq ND
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start, // căn trái các pt trong cột
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end, // đẩy về phải màn hình
              children: [
                //tạo nút bấm có biểu tượng : chuông và bánh răng
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_none, size: 28),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.settings_outlined, size: 28),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // --------------------------
            // Tiêu đề Welcome : in đậm, Charlie : in thường
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(text: "Welcome,\n"),
                  TextSpan(
                    text: "Charlie",
                    style: TextStyle(fontWeight: FontWeight.normal),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Ô tìm kiếm
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search), //icon tìm kiếm
                hintText: "Search",
                border: OutlineInputBorder(
                  // khung bo tròn,
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  //viền đổi màu khi được chọn.
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Text “Saved Places”
            const Text(
              "Saved Places",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 15),

            // GridView chứa hình ảnh
            Expanded(
              //GridView chiếm toàn bộ phần còn lại của màn hình
              child: GridView.count(
                crossAxisCount: 2, // chia 2 cột
                mainAxisSpacing: 12, // khoảng cách hàng
                crossAxisSpacing: 12, // KC cột
                children: [
                  placeCard('assets/Picture1.png', Colors.redAccent),
                  placeCard('assets/Picture2.png', Colors.lightBlue),
                  placeCard('assets/Picture3.png', Colors.blue),
                  placeCard('assets/Picture4.png', Colors.orangeAccent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------
  // Widget hiển thị 1 ảnh trong GridView
  Widget placeCard(String path, Color color) {
    return Container(
      // khung chứa ảnh
      decoration: BoxDecoration(
        // thêm
        color: color.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16), // bo gốc
        image: DecorationImage(
          image: AssetImage(path),
          fit: BoxFit.cover, // ảnh lấp đầy ô
          colorFilter: ColorFilter.mode(
            // lam ảnh diu
            Colors.black.withOpacity(0.1),
            BlendMode.darken,
          ),
        ),
      ),
    );
  }
}
