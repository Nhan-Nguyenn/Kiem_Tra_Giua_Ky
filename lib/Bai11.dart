import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bai11Detail.dart';
import 'package:flutter_application_1/Bai11api.dart';
import 'package:flutter_application_1/modal/Bai11news_article.dart';

class Bai11 extends StatefulWidget {
  const Bai11({super.key});

  @override
  State<Bai11> createState() => _Bai11State();
}

class _Bai11State extends State<Bai11> {
  late Future<List<Article>> _futureArticles;
  final NewsService _newsService = NewsService();

  @override
  void initState() {
    super.initState();
    _futureArticles = _newsService.fetchArticles();
  }

  Widget _buildArticleTile(Article article) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: ListTile(
        onTap: () {
          // Khi nhấn vào bài viết -> chuyển sang màn hình chi tiết
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Bai11Detail(article: article),
            ),
          );
        },
        // Hiển thị thumbnail
        leading: article.urlToImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  article.urlToImage!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported, size: 80, color: Colors.grey);
                  },
                ),
              )
            : const Icon(Icons.article, size: 50, color: Colors.blue),
        
        title: Text(
          article.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        
        subtitle: Text(
          article.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        
        isThreeLine: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin tức công nghệ', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<Article>>(
        future: _futureArticles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      'Lỗi khi tải tin tức: ${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _futureArticles = _newsService.fetchArticles();
                        });
                      },
                      child: const Text('Thử lại'),
                    )
                  ],
                ),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Không tìm thấy tin tức nào.'));
          } else {
            // Hiển thị danh sách tin tức
            final articles = snapshot.data!;
            return ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                return _buildArticleTile(articles[index]);
              },
            );
          }
        },
      ),
    );
  }
}