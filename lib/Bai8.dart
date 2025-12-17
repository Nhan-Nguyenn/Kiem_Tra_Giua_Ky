import 'package:flutter/material.dart';

class Bai8 extends StatefulWidget {
  const Bai8({super.key});

  @override
  State<Bai8> createState() => _Bai8State();
}

class _Bai8State extends State<Bai8> {
  // Biến trạng thái
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Trạng thái hiển thị lỗi
  bool _isUsernameError = false;
  bool _isPasswordError = false;
  
  // Trạng thái ẩn/hiện mật khẩu
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Hàm xử lý sự kiện Đăng nhập
  void _handleLogin() {
    // 1. Kiểm tra điều kiện
    final username = _usernameController.text;
    final password = _passwordController.text;

    // 2. Thiết lập trạng thái lỗi
    bool usernameError = username.isEmpty;
    bool passwordError = password.isEmpty;

    setState(() {
      _isUsernameError = usernameError;
      _isPasswordError = passwordError;
    });

    // 3. Xử lý khi đăng nhập thành công (nếu không có lỗi)
    if (!usernameError && !passwordError) {
      // Logic đăng nhập thành công thực tế sẽ được thêm vào đây
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đăng nhập thành công với Username: $username')),
      );
      // Bạn có thể chuyển hướng sang màn hình khác tại đây
    }
  }

  // Widget TextField chung cho tên người dùng
  Widget _buildUsernameField() {
    return TextField(
      controller: _usernameController,
      decoration: InputDecoration(
        labelText: 'Tên người dùng',
        labelStyle: TextStyle(color: _isUsernameError ? Colors.red : Colors.grey),
        prefixIcon: const Icon(Icons.person, color: Colors.blue),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(5.0)),
        ),
        // Viền khi có lỗi (như hình 2)
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(
            color: _isUsernameError ? Colors.red : Colors.grey.shade400,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(
            color: _isUsernameError ? Colors.red : Colors.blue,
            width: 2.0,
          ),
        ),
        // Hiển thị thông báo lỗi
        errorText: _isUsernameError ? 'Tên người dùng không được để trống' : null,
        errorStyle: const TextStyle(color: Colors.red),
      ),
      onChanged: (_) {
        // Xóa lỗi ngay lập tức khi người dùng bắt đầu nhập
        if (_isUsernameError) {
          setState(() {
            _isUsernameError = false;
          });
        }
      },
    );
  }

  // Widget TextField chung cho mật khẩu
  Widget _buildPasswordField() {
    return TextField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible, // Ẩn văn bản nếu _isPasswordVisible là false
      decoration: InputDecoration(
        labelText: 'Mật khẩu',
        labelStyle: TextStyle(color: _isPasswordError ? Colors.red : Colors.grey),
        prefixIcon: const Icon(Icons.lock, color: Colors.blue),
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible; // Đảo ngược trạng thái
            });
          },
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(5.0)),
        ),
        // Viền khi có lỗi
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(
            color: _isPasswordError ? Colors.red : Colors.grey.shade400,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(
            color: _isPasswordError ? Colors.red : Colors.blue,
            width: 2.0,
          ),
        ),
        // Hiển thị thông báo lỗi
        errorText: _isPasswordError ? 'Mật khẩu không được để trống' : null,
        errorStyle: const TextStyle(color: Colors.red),
      ),
      onChanged: (_) {
        // Xóa lỗi ngay lập tức khi người dùng bắt đầu nhập
        if (_isPasswordError) {
          setState(() {
            _isPasswordError = false;
          });
        }
      },
    );
  }

  // Widget nút Đăng nhập
  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity, // Chiếm toàn bộ chiều rộng
      child: ElevatedButton.icon(
        onPressed: _handleLogin,
        icon: const Icon(Icons.arrow_forward),
        label: const Text('Đăng nhập', style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30), // Bo góc nhiều
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SingleChildScrollView( // Đảm bảo không bị tràn khi bàn phím hiện lên
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Tên người dùng
              _buildUsernameField(),
              const SizedBox(height: 20),
              
              // Mật khẩu
              _buildPasswordField(),
              const SizedBox(height: 40),
              
              // Nút Đăng nhập
              _buildLoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}