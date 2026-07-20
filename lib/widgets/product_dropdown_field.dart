import 'package:flutter/material.dart';
import '../models/product_model.dart';

/// Dropdown reutilizable para seleccionar un producto del catalogo.
class ProductDropdownField extends StatelessWidget {
  final List<ProductModel> products;
  final int? selectedProductId;
  final ValueChanged<int?> onChanged;
  final String label;

  const ProductDropdownField({
    super.key,
    required this.products,
    required this.selectedProductId,
    required this.onChanged,
    this.label = 'Producto',
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      value: selectedProductId,
      decoration: InputDecoration(labelText: label),
      items: products
          .map((p) => DropdownMenuItem(value: p.id, child: Text(p.name)))
          .toList(),
      onChanged: onChanged,
      validator: (value) => value == null ? 'Selecciona un producto' : null,
    );
  }
}
