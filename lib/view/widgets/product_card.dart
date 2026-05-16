import 'package:flutter/material.dart';
import '../../model/product_model.dart';
import '../../routes/app_routes.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Image.network(
          product.thumbnail,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(product.title),
        subtitle: Text('${product.category} | \$${product.price}'),
        onTap: () {
          Get.toNamed(AppRoutes.detail, arguments: product);
        },
      ),
    );
  }
}
