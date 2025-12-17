// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const BookingCloneApp());
}

class BookingCloneApp extends StatelessWidget {
  const BookingCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BookingHomePage(),
    );
  }
}

class BookingHomePage extends StatelessWidget {
  const BookingHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // AppBar kiểu custom với thanh tìm kiếm viền vàng
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        elevation: 0,
        toolbarHeight: 110,
        automaticallyImplyLeading: false,
        title: Container(
          margin: const EdgeInsets.only(top: 18),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.orange, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: const [
              Icon(Icons.arrow_back_ios, color: Colors.black54, size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Xung quanh vị trí hiện tại",
                  style: TextStyle(color: Colors.black87, fontSize: 14),
                ),
              ),
              Text(
                "23 thg 10  –  24 thg 10",
                style: TextStyle(color: Colors.black87, fontSize: 13),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
        child: Column(
          children: [
            // Row Sắp xếp - Lọc - Bản đồ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                SmallTool(icon: Icons.swap_vert, label: "Sắp xếp"),
                SmallTool(icon: Icons.tune, label: "Lọc"),
                SmallTool(icon: Icons.map_outlined, label: "Bản đồ"),
              ],
            ),

            const SizedBox(height: 8),

            // Dòng "757 chỗ nghỉ"
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "757 chỗ nghỉ",
                style: TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ),

            const SizedBox(height: 8),

            // Danh sách khách sạn
            Expanded(
              child: ListView(
                children: const [
                  HotelCard(
                    image: "assets/Picture1.png",
                    title: "aNhill Boutique",
                    stars: 5,
                    rating: 9.5,
                    ratingText: "Xuất sắc · 95 đánh giá",
                    city: "Huế",
                    distance: "0,6km",
                    roomShort: "1 suite riêng tư: 1 giường",
                    price: "US\$109",
                    breakfast: true,
                  ),
                  Divider(height: 18, thickness: 1),
                  HotelCard(
                    image: "assets/Picture2.png",
                    title: "An Nam Hue Boutique",
                    stars: 5,
                    rating: 9.2,
                    ratingText: "Tuyệt hảo · 34 đánh giá",
                    city: "Cư Chính",
                    distance: "0,9km",
                    roomShort: "1 phòng khách sạn: 1 giường",
                    price: "US\$20",
                    breakfast: true,
                  ),
                  Divider(height: 18, thickness: 1),
                  HotelCard(
                    image: "assets/Picture3.png",
                    title: "Huế Jade Hill Villa",
                    stars: 0,
                    rating: 8.0,
                    ratingText: "Rất tốt · 1 đánh giá",
                    city: "Cư Chính",
                    distance: "1,3km",
                    roomShort: "1 biệt thự nguyên căn – 1.000 m²:",
                    roomDetail:
                        "4 giường · 3 phòng ngủ · 1 phòng                                                  khách · 3 phòng tắm",
                    price: "US\$285",
                    breakfast: false,
                    extraNote:
                        "Chỉ còn 1 căn với giá này trên Booking.com", // đỏ
                    paymentNote: "Không cần thanh toán trước",
                  ),
                  Divider(height: 18, thickness: 1),
                  HotelCard(
                    image: "assets/Picture4.png",
                    title: "Êm Villa",
                    stars: 4,
                    rating: 9.0,
                    ratingText: "Tuyệt vời · 22 đánh giá",
                    city: "Huế",
                    distance: "1,1km",
                    roomShort: "1 phòng khách sạn: 1 giường",
                    price: "US\$75",
                    breakfast: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// small tool button under search
class SmallTool extends StatelessWidget {
  final IconData icon;
  final String label;
  const SmallTool({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.black87),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

// HotelCard widget: image left, content right
// HotelCard widget: image left, content right
class HotelCard extends StatelessWidget {
  final String image;
  final String title;
  final int stars;
  final double rating;
  final String ratingText;
  final String city;
  final String distance;
  final String roomShort;
  final String? roomDetail;
  final String price;
  final bool breakfast;
  final String? extraNote;
  final String? paymentNote;

  const HotelCard({
    super.key,
    required this.image,
    required this.title,
    required this.stars,
    required this.rating,
    required this.ratingText,
    required this.city,
    required this.distance,
    required this.roomShort,
    required this.price,
    this.roomDetail,
    this.breakfast = false,
    this.extraNote,
    this.paymentNote,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT: image with rounded corner and badge on top-left
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  image,
                  width: 130,
                  height: 130,
                  fit: BoxFit.cover,
                ),
              ),
              if (breakfast)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[700],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      "Bao bữa sáng",
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 12),

          // RIGHT: content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title + heart
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.favorite_border, color: Colors.black54),
                  ],
                ),

                // ✅ Thêm dòng này:
                if (title == "Huế Jade Hill Villa") ...[
                  const SizedBox(height: 2),
                  const Text(
                    "Được quản lý bởi một host cá nhân",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black87,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],

                const SizedBox(height: 6),

                if (stars > 0)
                  Row(
                    children: List.generate(
                      stars,
                      (i) => const Padding(
                        padding: EdgeInsets.only(right: 4.0),
                        child: Icon(Icons.star, color: Colors.amber, size: 15),
                      ),
                    ),
                  ),

                if (stars > 0) const SizedBox(height: 6),

                // rating
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[700],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        ratingText,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "$city · Cách bạn $distance",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  roomShort,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                if (roomDetail != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    roomDetail!,
                    style: const TextStyle(fontSize: 12, height: 1.25),
                  ),
                ],

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          price,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Đã bao gồm thuế và phí",
                          style: TextStyle(fontSize: 11, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),

                if (extraNote != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    extraNote!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ],
                if (paymentNote != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.check, size: 14, color: Colors.black),
                      const SizedBox(width: 6),
                      Text(
                        paymentNote!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
