import 'package:flutter/material.dart';

class Bai2 extends StatelessWidget {
  const Bai2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 2')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12.0),
          child: myBody(),
        ),
      ),
    );
  }
}

Widget myBody() {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        block1(),
        const SizedBox(height: 10),
        block2(),
        const SizedBox(height: 20),
        block3(),
        const SizedBox(height: 30),
        const Text(
          "Saved Places",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        block4(),
      ],
    ),
  );
}

Widget block1() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      IconButton(
        onPressed: () {},
        icon: const Icon(Icons.notifications_none, color: Colors.black),
      ),
      IconButton(
        onPressed: () {},
        icon: const Icon(Icons.star_border, color: Colors.black),
      ),
    ],
  );
}

Widget block2() {
  return RichText(
    text: const TextSpan(
      children: [
        TextSpan(
          text: "Welcome, ",
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextSpan(
          text: "Charlie",
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
          ),
        ),
      ],
    ),
  );
}

Widget block3() {
  return TextField(
    decoration: InputDecoration(
      prefixIcon: const Icon(Icons.search, color: Colors.blue),
      hintText: "Search",
      hintStyle: const TextStyle(fontSize: 16),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
    ),
  );
}

Widget block4() {
  return GridView.count(
    crossAxisCount: 2,
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    childAspectRatio: 1,
    children: [
      imageCard("assets/images/Picture1.png"),
      imageCard("assets/images/Picture2.png"),
      imageCard("assets/images/Picture3.png"),
      imageCard("assets/images/Picture4.png"),
    ],
  );
}

Widget imageCard(String path) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 5,
          offset: const Offset(2, 4),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        path,
        fit: BoxFit.cover,
      ),
    ),
  );
}
