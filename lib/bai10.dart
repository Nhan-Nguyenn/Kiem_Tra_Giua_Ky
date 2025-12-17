import 'dart:math';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Bai10 extends StatefulWidget {
  const Bai10({Key? key}) : super(key: key);

  @override
  State<Bai10> createState() => _Bai10State();
}

class _Bai10State extends State<Bai10> {
  late Future<List<dynamic>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = fetchProducts();
  }

	Future<List<dynamic>> fetchProducts() async {
		try {
			final dio = Dio();
			final response = await dio.get('https://fakestoreapi.com/products');
			if (response.statusCode == 200) {
				return response.data as List<dynamic>;
			}
			throw Exception('Failed to load products');
		} catch (e) {
			rethrow;
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: Colors.white,
			appBar: AppBar(
        backgroundColor: const Color(0xFFFF6A00),
        title: const Text('Shopee-like Shop'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: null, // UI-only
                ),
                // badge
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('0', style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
        ],
			),
      body: Column(
        children: [
          // Search bar (UI only)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      enabled: false, // UI only
                      decoration: const InputDecoration(
                        hintText: 'Tìm kiếm sản phẩm, thương hiệu và hơn thế nữa',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: const Icon(Icons.tune, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
      future: _futureProducts,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return const Center(child: Text('No products found'));
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.58,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final item = products[index] as Map<String, dynamic>;
              final title = item['title'] ?? 'No title';
              final price = item['price']?.toString() ?? '';
              final image = item['image'] ?? '';
              // Seeded rating so it stays stable per product (uses product id if available)
              final id = item['id'] is int ? item['id'] as int : index;
              final rating = Random(id).nextInt(5) + 1; // 1..5
              return _ProductCard(
                title: title,
                imageUrl: image,
                price: price,
                rating: rating,
              );
            },
          ),
        );
      },
    ), // FutureBuilder
  ), // Expanded
], // Column children
), // Column
); // Scaffold
}
}

class _ProductCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String price;
  final int rating;

  const _ProductCard({
    Key? key,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.rating,
  }) : super(key: key);

  Widget _buildStars(int count) {
    return Row(
      children: List.generate(5, (i) {
        return Icon(
          i < count ? Icons.star : Icons.star_border,
          size: 14,
          color: i < count ? Colors.amber : Colors.grey.shade400,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              child: imageUrl.isNotEmpty
                  ? Image.network(imageUrl, fit: BoxFit.cover)
                  : Container(color: Colors.grey.shade200),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                      Text('\$${price}',
                        style: const TextStyle(
                          color: Color(0xFFFF6A00),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        )),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildStars(rating),
                    const SizedBox(width: 6),
                    Text('$rating.0', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}