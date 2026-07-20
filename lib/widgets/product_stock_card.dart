import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/app_colors.dart';
import '../models/location_record_model.dart';

/// Card que muestra el stock de un producto dentro de una ubicacion.
/// Incluye acciones de editar y eliminar, y tap para ver historial.
class ProductStockCard extends StatelessWidget {
  final LocationRecordModel record;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ProductStockCard({
    super.key,
    required this.record,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd/MM/yyyy  HH:mm').format(record.fecha);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      record.product.name.toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.primaryRedDark,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: AppColors.primaryRed),
                    onPressed: onEdit,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error),
                    onPressed: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text('Stock: ${record.stockTotal}',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(dateStr, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 4),
              Wrap(
                spacing: 12,
                children: [
                  Text('Cajas: ${record.cantidadCajas}'),
                  Text('Unid/caja: ${record.unidadPorCaja}'),
                  Text('Sueltas: ${record.unidadesSueltas}'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
