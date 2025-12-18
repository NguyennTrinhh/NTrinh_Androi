import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Xung quanh vị trí hiện tại",
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
            Text(
              "23 thg 10 – 24 thg 10",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Thanh công cụ
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _toolButton(Icons.swap_vert, "Sắp xếp"),
                _toolButton(Icons.filter_list, "Lọc"),
                _toolButton(Icons.map, "Bản đồ"),
              ],
            ),
          ),
          const Divider(height: 1),

          // Danh sách khách sạn
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                hotelCard(
                  image: "assets/images/place.webp",
                  tag: "Bao bữa sáng",
                  name: "aNhill Boutique",
                  rating: 9.5,
                  reviews: 95,
                  address: "Huế · Cách bạn 0,6km",
                  room: "1 suite riêng tư: 1 giường",
                  price: "US\$109",
                ),
                hotelCard(
                  image: "assets/images/place3.webp",
                  tag: "Bao bữa sáng",
                  name: "An Nam Hue Boutique",
                  rating: 9.2,
                  reviews: 34,
                  address: "Cự Chính · Cách bạn 0,9km",
                  room: "1 phòng khách sạn: 1 giường",
                  price: "US\$20",
                ),
                hotelCard(
                  image: "assets/images/place1.jpg",
                  tag: "Bao bữa sáng",
                  name: "Huế Jade Hill Villa",
                  rating: 8.0,
                  reviews: 1,
                  address: "Cự Chính · Cách bạn 1,3km",
                  room:
                      "1 biệt thự nguyên căn – 1.000 m²\n4 giường · 3 phòng ngủ · 1 phòng khách",
                  price: "US\$285",
                ),
                hotelCard(
                  image: "assets/images/place2.jpg",
                  tag: "Bao bữa sáng",
                  name: "Êm Villa",
                  rating: 8.8,
                  reviews: 10,
                  address: "Huế · Cách bạn 1,1km",
                  room: "1 phòng nghỉ hiện đại, ban công hướng vườn",
                  price: "US\$95",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _toolButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[800], size: 20),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[800])),
      ],
    );
  }

  Widget hotelCard({
    required String image,
    required String tag,
    required String name,
    required double rating,
    required int reviews,
    required String address,
    required String room,
    required String price,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh bên trái
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    image,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),

            // Thông tin bên phải
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue[800],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          rating.toString(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Xuất sắc · $reviews đánh giá",
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(address,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                  const SizedBox(height: 4),
                  Text(room,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade800)),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(price,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black)),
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
