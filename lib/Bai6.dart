import 'package:flutter/material.dart';

class Bai6 extends StatefulWidget {
  const Bai6({super.key});

  @override
  State<Bai6> createState() => _Bai6State();
}

class _Bai6State extends State<Bai6> {
  int _counter = -1;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }
  void _resetCounter() {
    setState(() {
      _counter = 0; 
    });
  }

  Widget _buildCurrentValue() {
    Color valueColor;
    if (_counter < 0) {
      valueColor = Colors.red;
    } else if (_counter > 0) {
      valueColor = Colors.green;
    } else {
      valueColor = Colors.black;
    }

    return Column(
      children: [
        const Text(
          'Giá trị hiện tại',
          style: TextStyle(
            fontSize: 18,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '$_counter',
          style: TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  // Widget cho các nút điều khiển
  Widget _buildControlButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // Nút Giảm (Màu đỏ)
        ElevatedButton(
          onPressed: _decrementCounter,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Giảm', style: TextStyle(fontSize: 16)),
        ),
        const SizedBox(width: 15),
        
        // Nút Reset (Màu xám)
        ElevatedButton(
          onPressed: _resetCounter,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Reset', style: TextStyle(fontSize: 16)),
        ),
        const SizedBox(width: 15),

        // Nút Tăng (Màu xanh lá)
        ElevatedButton(
          onPressed: _incrementCounter,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Tăng', style: TextStyle(fontSize: 16)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        title: const Text('Ứng dụng Đếm Số', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      // Body
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildCurrentValue(),
            const SizedBox(height: 100),
            _buildControlButtons(),
          ],
        ),
      ),
    );
  }
}