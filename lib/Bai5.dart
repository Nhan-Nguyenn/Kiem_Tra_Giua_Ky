import 'dart:async';
import 'package:flutter/material.dart';

class Bai5 extends StatefulWidget {
  const Bai5({super.key});

  @override
  State<Bai5> createState() => _Bai5State();
}

class _Bai5State extends State<Bai5> {
  final TextEditingController _textEditingController = TextEditingController();
  int _initialSeconds = 10;
  int _currentSeconds = 10;
  Timer? _timer;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _textEditingController.text = _initialSeconds.toString();
    _currentSeconds = _initialSeconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _textEditingController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();

    int? inputSeconds = int.tryParse(_textEditingController.text);
    if (inputSeconds == null || inputSeconds <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập số giây hợp lệ (> 0)')),
      );
      return;
    }

    setState(() {
      _initialSeconds = inputSeconds;
      _currentSeconds = _initialSeconds;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds > 0) {
        setState(() {
          _currentSeconds--;
        });
      } else {
        _timer?.cancel();
        setState(() {
          _isRunning = false;
        });
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _currentSeconds = int.tryParse(_textEditingController.text) ?? 0; 
      _isRunning = false;
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  Widget _buildTimerBody() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          _buildInputField(),
          const SizedBox(height: 80),
          _buildTimeDisplay(),
          const SizedBox(height: 80),
          _buildControlButtons(),
        ],
      ),
    );
  }
  
  Widget _buildInputField() {
    return TextField(
      controller: _textEditingController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Nhập số giây cần đếm',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
      ),
      style: const TextStyle(fontSize: 18),
      onChanged: (value) {

        _resetTimer();
      },
    );
  }

  Widget _buildTimeDisplay() {
    return Text(
      _formatTime(_currentSeconds),
      style: const TextStyle(
        fontSize: 80,
        fontWeight: FontWeight.bold,
        color: Colors.green,
      ),
    );
  }
  Widget _buildControlButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // Nút Bắt đầu
        ElevatedButton(
          onPressed: _isRunning ? null : _startTimer,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(_isRunning ? 'Đang chạy...' : 'Bắt đầu', style: const TextStyle(fontSize: 18)),
        ),
        const SizedBox(width: 20),
        
        // Nút Đặt lại
        ElevatedButton(
          onPressed: _currentSeconds != (int.tryParse(_textEditingController.text) ?? 0) ? _resetTimer : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade400,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Đặt lại', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }

  // --- Hàm build chính ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bộ đếm thời gian', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: const [
        ],
      ),
      body: Center(
        child: _buildTimerBody(), 
      ),
    );
  }
}