import 'dart:convert';
import 'package:app_cuoi_ky/model/product_list_reponse.dart';
import 'package:app_cuoi_ky/view/product_detail.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final url = Uri.parse('https://api.escuelajs.co/api/v1/products');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final parsed = json.decode(response.body);
        List<Product> productList = List<Product>.from(parsed.map((model) => Product.fromJson(model)));
        setState(() {
          products = productList;
        });
      } else {
        throw Exception('Không thể tải danh sách sản phẩm');
      }
    } catch (e) {
      print('Lỗi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách Sản phẩm'),
      ),
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12.0),
                title: Text(
                  '${products[index].id} - ${products[index].title}', 
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Giá: \$${products[index].price.toString()}'),
                leading: CachedNetworkImage(
                  imageUrl: products[index].images[0],
                  placeholder: (context, url) => const CircularProgressIndicator(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailScreen(product: products[index]),
                    ),
                  );

                  if (result == true) {
                    fetchData();
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
