import 'package:flutter/material.dart';
import 'package:pertemuan10_2306085/models/product_model.dart';

class ProductCard extends StatelessWidget {

  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ProductCard({
    super.key, 
    required this.product, 
    required this.onTap, 
    this.onEdit, 
    this.onDelete
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
      vertical: 8,
      ),
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
     ),
     child: ListTile(
     title: Text(
      product.name,
          style: const TextStyle(
         fontWeight: FontWeight.w600,
            ),
          ),
         subtitle: Column(
            crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
                                          Text(product.description),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Rp ${product.price.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              color: Colors.grey[700],
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
  }
}
