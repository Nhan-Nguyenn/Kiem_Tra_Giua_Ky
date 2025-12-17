import 'package:flutter/material.dart';

import 'Bai1.dart';
import 'Bai2.dart';
import 'Bai3.dart';
import 'Bai4.dart';
import 'Bai5.dart';
import 'Bai6.dart';
import 'Bai7.dart';
import 'Bai8.dart';
import 'Bai9.dart';
import 'bai10.dart';
import 'Bai11.dart';
import 'Bai12DNTC.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Nhóm 5',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ===== MAP BÀI =====
  Widget _getPage(int n) {
    switch (n) {
      case 1: return const Bai1();
      case 2: return const Bai2();
      case 3: return const Bai3();
      case 4: return const Bai4();
      case 5: return const Bai5();
      case 6: return const Bai6();
      case 7: return const Bai7();
      case 8: return const Bai8();
      case 9: return const Bai9();
      case 10: return const Bai10();
      case 11: return const Bai11();
      case 12: return const Bai12();
      default:
        return const Scaffold(
          body: Center(child: Text('Chưa có bài')),
        );
    }
  }

  // ===== ANIMATION MƯỢT: FADE + SLIDE =====
  void _open(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) {
          final slide = Tween<Offset>(
            begin: const Offset(0.05, 0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
          );

          final fade = Tween<double>(begin: 0, end: 1).animate(animation);

          return SlideTransition(
            position: slide,
            child: FadeTransition(
              opacity: fade,
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: const Text(
          'Bài Kiểm Tra Giữa Kì',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView.builder(
          itemCount: 12,
          itemBuilder: (context, index) {
            final n = index + 1;
            return ListTile(
              leading: const Icon(Icons.menu_book_outlined, color: Colors.black),
              title: Text(
                'Bài $n',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () => _open(context, _getPage(n)),
            );
          },
        ),
      ),

      // ================= BODY =================
      body: Center(
        child: Card(
          elevation: 8,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // ===== ICON =====
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black12),
                  ),
                  child: const Icon(
                    Icons.school_outlined,
                    size: 42,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Thông Tin Sinh Viên',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 20),
                const Divider(),

                _infoRow('Họ và Tên', 'Nguyễn Tấn Nhân'),
                _infoRow('Mã Sinh Viên', '22T1020279'),
                _infoRow('Lớp / Nhóm', 'Nhóm 5'),
                _infoRow('Giảng Viên', 'ThS. Nguyễn Dũng'),

              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===== WIDGET DÒNG THÔNG TIN =====
  static Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              '$label:',
              style: const TextStyle(
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
