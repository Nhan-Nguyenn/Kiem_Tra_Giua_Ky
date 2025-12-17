import 'package:flutter/material.dart';
import 'package:flutter_application_1/modal/Bai11news_article.dart';
import 'package:url_launcher/url_launcher.dart';
// Cần thêm gói url_launcher

class Bai11Detail extends StatelessWidget {
  final Article article;
  
  const Bai11Detail({super.key, required this.article});

  // Hàm mở URL trong trình duyệt
  void _launchURL() async {
    final uri = Uri.parse(article.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Xử lý lỗi nếu không thể mở URL
      debugPrint('Không thể mở URL: ${article.url}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết tin tức', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Tiêu đề
            Text(
              article.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // 2. Tác giả và nguồn
            Text(
              'Nguồn: ${article.sourceName ?? 'Không rõ'} | Tác giả: ${article.author ?? 'Vô danh'}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),

            // 3. Hình ảnh
            if (article.urlToImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  article.urlToImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox.shrink(); // Ẩn hình nếu lỗi
                  },
                ),
              ),
            const SizedBox(height: 15),

            // 4. Nội dung đầy đủ
            Text(
              article.content ?? article.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),

            // 5. Nút mở link gốc
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _launchURL,
                icon: const Icon(Icons.public),
                label: const Text('Đọc bài viết gốc'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}