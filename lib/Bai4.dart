import 'package:flutter/material.dart';

class Bai4 extends StatelessWidget{
  const Bai4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 4')),
      body: SafeArea(child: myBody()),
    );
  }
}

Widget myBody(){
  return ListView(
    scrollDirection: Axis.vertical,
    children: List.generate(5, (index) => block1())
  );
}
Widget block1(){
    return Container(
      margin: EdgeInsets.only(left: 20,right: 20,top: 0, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: const DecorationImage(
          image: AssetImage("assets/images/anh2.png"),
          fit: BoxFit.cover,
          opacity: 1,
        ),
      ),
      padding: EdgeInsets.all(10),
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("XML và ứng dụng - Nhóm 1",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 14)),
                  Text("2025-2026.1.001",style: TextStyle(color: Colors.white,fontSize: 12)),
                ],
              ),
              Text("53 học viên",style: TextStyle(color: Colors.white,fontSize: 12)),
            ],
          ),
          IconButton(onPressed: null,icon:  const Icon(Icons.more_horiz,color: Colors.white))
        ],
        ),
    );
}


