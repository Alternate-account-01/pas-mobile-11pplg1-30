import 'package:flutter/material.dart';
import 'package:pas_mobile_11_pplg_1_30/models/product.dart';

class ProductCard extends StatelessWidget {
  final TripiTropi product;
  final VoidCallback onToggleFavorite;
  final bool showDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.onToggleFavorite,
    this.showDelete = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: Image.network(
          product.image,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(product.title),
        subtitle: Text(
          "Price: \$${product.price.toStringAsFixed(2)}\n"
          "Category: ${product.category.toString().split('.').last}",
        ),
        trailing: IconButton(
          icon: Icon(
            showDelete
                ? Icons.delete
                : (product.isDone ? Icons.favorite : Icons.favorite_border),
            color: product.isDone ? Colors.red : Colors.grey,
          ),
          onPressed: onToggleFavorite,
        ),
      ),
    );
  }
}
