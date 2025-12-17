import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Bai1 extends StatelessWidget {
  const Bai1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1')),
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
  return Column(children: [block1(),block2(),block3(), block4()]);
}

Widget block1() {
  var src="https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?q=80&w=843&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
  return Image.network(src);
}
Widget block2() {
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("My name is Nhan", style: TextStyle(fontWeight: FontWeight.bold),),
            Text("I from VietNam", style: TextStyle(color: Colors.grey),),
          ],
        ),
        Row(
          children: [
            Icon(Icons.star, color: CupertinoColors.destructiveRed,),
            Text("41"),
          ],
        )
      ],
    ),
  );
}
Widget block3() {
  // ignore: unused_label
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(children: [Icon(Icons.call, color: Colors.blue,), Text("CALL", style: TextStyle(color: Colors.blue),),],),
      Column(children: [Icon(Icons.route, color: Colors.blue), Text("ROUTE", style: TextStyle(color: Colors.blue)),],),
      Column(children: [Icon(Icons.share, color: Colors.blue), Text("SHARE", style: TextStyle(color: Colors.blue)),],),
    ]
  );
}
Widget block4() {
  var src="This is my cat, is so bieutiful";
  return Padding(padding: const EdgeInsets.all(8.0),child: Text(src),);
}