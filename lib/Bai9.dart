import 'package:flutter/material.dart';

class Bai9 extends StatefulWidget {
  const Bai9({super.key});

  @override
  State<Bai9> createState() => _Bai9State();
}

class _Bai9State extends State<Bai9> {
  // Biến trạng thái để kiểm soát nhập liệu
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  
  // Biến trạng thái để kiểm soát lỗi (viền đỏ và text lỗi)
  bool _isNameError = false;
  bool _isEmailError = false;
  bool _isPasswordError = false;
  bool _isConfirmPasswordError = false;
  
  // Biến trạng thái ẩn/hiện mật khẩu
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Hàm xử lý sự kiện Đăng ký
  void _handleSignUp() {
    // 1. Lấy giá trị nhập vào
    final name = _nameController.text;
    final email = _emailController.text;
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // 2. Kiểm tra lỗi và thiết lập trạng thái lỗi
    bool nameError = name.isEmpty;
    bool emailError = email.isEmpty;
    bool passwordError = password.isEmpty;
    bool confirmPasswordError = confirmPassword.isEmpty;
    
    // Thêm logic kiểm tra mật khẩu khớp
    if (!passwordError && !confirmPasswordError && password != confirmPassword) {
      confirmPasswordError = true;
      // Trong trường hợp thực tế, bạn sẽ hiển thị thông báo lỗi chi tiết hơn
    }

    // Cập nhật trạng thái
    setState(() {
      _isNameError = nameError;
      _isEmailError = emailError;
      _isPasswordError = passwordError;
      _isConfirmPasswordError = confirmPasswordError;
    });

    // 3. Xử lý khi đăng ký thành công
    if (!nameError && !emailError && !passwordError && !confirmPasswordError) {
      // Logic đăng ký thành công
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đăng ký tài khoản thành công!')),
      );
      // Chuyển hướng hoặc xử lý tiếp theo...
    }
  }
  
  // Hàm tạo InputDecoration với logic xử lý lỗi chung
  InputDecoration _buildInputDecoration({
    required String labelText,
    required IconData prefixIcon,
    required bool isError,
    required String errorText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: TextStyle(color: isError ? Colors.red : Colors.grey),
      prefixIcon: Icon(prefixIcon, color: Colors.blue),
      suffixIcon: suffixIcon,
      
      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
      
      // Viền khi có lỗi (như hình 2)
      enabledBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
        borderSide: BorderSide(
          color: isError ? Colors.red : Colors.grey.shade400,
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
        borderSide: BorderSide(
          color: isError ? Colors.red : Colors.blue,
          width: 2.0,
        ),
      ),
      // Hiển thị thông báo lỗi
      errorText: isError ? errorText : null,
      errorStyle: const TextStyle(color: Colors.red, height: 0.1), // Giảm khoảng cách giữa lỗi và field
      border: const OutlineInputBorder(), // Viền chung (fallback)
    );
  }

  // Widget TextField cho Họ tên
  Widget _buildNameField() {
    return TextField(
      controller: _nameController,
      decoration: _buildInputDecoration(
        labelText: 'Họ tên',
        prefixIcon: Icons.person,
        isError: _isNameError,
        errorText: 'Vui lòng nhập họ tên',
      ),
      onChanged: (_) {
        if (_isNameError) {
          setState(() => _isNameError = false);
        }
      },
    );
  }

  // Widget TextField cho Email
  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: _buildInputDecoration(
        labelText: 'Email',
        prefixIcon: Icons.email,
        isError: _isEmailError,
        errorText: 'Vui lòng nhập email',
      ),
      onChanged: (_) {
        if (_isEmailError) {
          setState(() => _isEmailError = false);
        }
      },
    );
  }

  // Widget TextField cho Mật khẩu
  Widget _buildPasswordField() {
    return TextField(
      controller: _passwordController,
      obscureText: !_isPasswordVisible, 
      decoration: _buildInputDecoration(
        labelText: 'Mật khẩu',
        prefixIcon: Icons.lock,
        isError: _isPasswordError,
        errorText: 'Vui lòng nhập mật khẩu',
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() => _isPasswordVisible = !_isPasswordVisible);
          },
        ),
      ),
      onChanged: (_) {
        if (_isPasswordError) {
          setState(() => _isPasswordError = false);
        }
      },
    );
  }

  // Widget TextField cho Xác nhận mật khẩu
  Widget _buildConfirmPasswordField() {
    String errorMsg = 'Vui lòng xác nhận mật khẩu';
    // Hiển thị lỗi khớp mật khẩu
    if (_isConfirmPasswordError && _passwordController.text.isNotEmpty && _passwordController.text != _confirmPasswordController.text) {
        errorMsg = 'Mật khẩu xác nhận không khớp';
    }
    
    return TextField(
      controller: _confirmPasswordController,
      obscureText: !_isConfirmPasswordVisible, 
      decoration: _buildInputDecoration(
        labelText: 'Xác nhận mật khẩu',
        prefixIcon: Icons.lock,
        isError: _isConfirmPasswordError,
        errorText: errorMsg,
        suffixIcon: IconButton(
          icon: Icon(
            _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible);
          },
        ),
      ),
      onChanged: (_) {
        if (_isConfirmPasswordError) {
          setState(() => _isConfirmPasswordError = false);
        }
      },
    );
  }

  // Widget nút Đăng ký
  Widget _buildSignUpButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _handleSignUp,
        icon: const Icon(Icons.person_add),
        label: const Text('Đăng ký', style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký tài khoản', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      // Đặt màu nền là màu tím nhạt như trong ảnh
      backgroundColor: const Color.fromRGBO(240, 240, 255, 1.0), 
      
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _buildNameField(),
              const SizedBox(height: 20),
              
              _buildEmailField(),
              const SizedBox(height: 20),
              
              _buildPasswordField(),
              const SizedBox(height: 20),
              
              _buildConfirmPasswordField(),
              const SizedBox(height: 40),
              
              _buildSignUpButton(),
            ],
          ),
        ),
      ),
    );
  }
}