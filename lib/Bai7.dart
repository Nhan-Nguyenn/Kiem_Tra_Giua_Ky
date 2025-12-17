import 'package:flutter/material.dart';
import 'dart:math';

class Bai7 extends StatefulWidget {
  const Bai7({super.key});

  @override
  State<Bai7> createState() => _Bai7State();
}

class _Bai7State extends State<Bai7> {
  // Danh sách các màu cơ bản và tên tương ứng
  final Map<String, Color> _namedColors = const {
    'Đỏ': Colors.red,
    'Xanh Dương': Colors.blue,
    'Xanh Lá': Colors.green,
    'Vàng': Colors.yellow,
    'Tím': Colors.purple,
    'Cam': Colors.orange,
    'Hồng': Colors.pink,
    'Xám': Colors.grey,
    'Xanh Ngọc': Colors.teal,
    'Nâu Đất': Color.fromRGBO(139, 100, 87, 1.0), 
  };

  Color _backgroundColor = const Color.fromRGBO(139, 100, 87, 1.0); 
  String _backgroundColorName = 'Nâu Đất'; 

  void _changeBackgroundColor() {
    final random = Random();
    final colorNames = _namedColors.keys.toList();
    final randomName = colorNames[random.nextInt(colorNames.length)];
    final newColor = _namedColors[randomName]!;
    setState(() {
      _backgroundColor = newColor;
      _backgroundColorName = randomName;
    });
  }

  Widget _buildCurrentColorText() {
    return Column(
      children: [
        Text(
          'Màu hiện tại: $_backgroundColorName',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w400,
            color: Colors.white, 
          ),
        ),
      ],
    );
  }
  Widget _buildChangeColorButton() {
    return ElevatedButton(
      onPressed: _changeBackgroundColor,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, 
        foregroundColor: Colors.black, 
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: const Text('Đổi màu', style: TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor, 
      
      appBar: AppBar(
        title: const Text(
          'Ứng dụng Đổi màu nền',
          style: TextStyle(color: Colors.black87),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal, 
      ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildCurrentColorText(),
            const SizedBox(height: 15),
            _buildChangeColorButton(),
          ],
        ),
      ),
    );
  }
}