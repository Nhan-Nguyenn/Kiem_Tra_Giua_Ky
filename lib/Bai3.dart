import 'package:flutter/material.dart';

class Bai3 extends StatelessWidget {
  const Bai3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: myBody(context),
    );
  }
}

Widget myBody(BuildContext context) {
  return Column(
    children: [
      headerSection(context),
      optionButtons(),
      const SizedBox(height: 5),
      totalPlaces(),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(10),
          children: [
            block1(),
            const SizedBox(height: 10),
            block2(),
            const SizedBox(height: 10),
            block3(),
          ],
        ),
      ),
    ],
  );
}

// ----------------- HEADER -----------------
Widget headerSection(BuildContext context) {
  return Container(
    color: const Color(0xFF0058B0), // màu xanh Booking
    padding: const EdgeInsets.only(top: 50, bottom: 10),
    child: Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 15),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.amber, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Xung quanh vị trí hiện tại",
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ],
              ),
              const Text(
                "23 thg 10 – 24 thg 10",
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// ----------------- OPTIONS -----------------
Widget optionButtons() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: const BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 3,
          offset: Offset(0, 2),
        )
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        optionItem(Icons.sort, "Sắp xếp"),
        optionItem(Icons.filter_list, "Lọc"),
        optionItem(Icons.map_outlined, "Bản đồ"),
      ],
    ),
  );
}

// ----------------- TỔNG SỐ CHỖ NGHỈ -----------------
Widget totalPlaces() {
  return Container(
    alignment: Alignment.centerLeft,
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
    child: const Text(
      "757 chỗ nghỉ",
      style: TextStyle(
        fontSize: 14,
        color: Colors.black87,
      ),
    ),
  );
}

class optionItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const optionItem(this.icon, this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

// ----------------- BLOCK VILLA 1 -----------------
Widget block1() {
  return villaBlock(
    image:
        "https://images.unsplash.com/photo-1760696156052-71af50b8b269?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwxMXx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=60&w=1000",
    title: "aNhill Boutique",
    rating: 9.5,
    reviewText: "Xuất sắc · 95 đánh giá",
    location: "Huế · Cách bạn 0,6km",
    room: "1 suite riêng tư: 1 giường",
    price: "US\$109",
    label: "Bao bữa sáng",
  );
}

// ----------------- BLOCK VILLA 2 -----------------
Widget block2() {
  return villaBlock(
    image:
        "https://images.unsplash.com/photo-1760696156052-71af50b8b269?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwxMXx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=60&w=1000",
    title: "An Nam Hue Boutique",
    rating: 9.2,
    reviewText: "Tuyệt hảo · 34 đánh giá",
    location: "Cư Chinh · Cách bạn 0,9km",
    room: "1 phòng khách sạn: 1 giường",
    price: "US\$20",
    label: "Bao bữa sáng",
  );
}

// ----------------- BLOCK VILLA 3 -----------------
Widget block3() {
  return villaBlock(
    image:
        "https://images.unsplash.com/photo-1760681555815-ccaae18f6e06?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687",
    title: "Huế Jade Hill Villa",
    rating: 8.0,
    reviewText: "Rất tốt · 1 đánh giá",
    location: "Cư Chinh · Cách bạn 1,3km",
    room: "1 biệt thự nguyên căn – 1.000 m²",
    price: "US\$285",
    label: "Bao bữa sáng",
  );
}

// ----------------- WIDGET CHUNG -----------------
Widget villaBlock({
  required String image,
  required String title,
  required double rating,
  required String reviewText,
  required String location,
  required String room,
  required String price,
  required String label,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black12.withOpacity(0.1),
          blurRadius: 5,
          offset: const Offset(0, 3),
        )
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ảnh bên trái
        Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: Image.network(
                image,
                width: 130,
                height: 130,
                fit: BoxFit.cover,
              ),
            ),
            if (label.isNotEmpty)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.green.shade700,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 10),

        // Nội dung bên phải
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tiêu đề + tim
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Icon(Icons.favorite_border, size: 20),
                  ],
                ),
                const SizedBox(height: 3),

                // Sao
                Row(
                  children: List.generate(
                      5,
                      (index) => const Icon(Icons.star,
                          size: 14, color: Colors.amber)),
                ),
                const SizedBox(height: 4),

                // Điểm đánh giá
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        rating.toString(),
                        style:
                            const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      reviewText,
                      style:
                          const TextStyle(fontSize: 13, color: Colors.black87),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Vị trí
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 14, color: Colors.black54),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        style: const TextStyle(
                            fontSize: 13, color: Colors.black87),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Phòng
                Text(
                  room,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),

                // Giá
                Text(
                  price,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                const SizedBox(height: 2),

                Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: const Text(
                    "Đã bao gồm thuế và phí",
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
