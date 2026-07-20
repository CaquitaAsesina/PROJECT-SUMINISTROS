import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../controllers/location_controller.dart';
import '../../models/location_record_model.dart';

/// Muestra el historial completo de un producto dentro de una ubicacion,
/// ordenado por fecha (mas reciente primero).
class ProductHistoryScreen extends StatelessWidget {
  final String locationCode;
  final int productId;
  final String productName;

  const ProductHistoryScreen({
    super.key,
    required this.locationCode,
    required this.productId,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LocationController>();

    return Scaffold(
      appBar: AppBar(title: Text('Historial: $productName')),
      body: FutureBuilder<List<LocationRecordModel>>(
        future: controller.getProductHistory(
            locationCode: locationCode, productId: productId),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final history = snapshot.data ?? [];
          if (history.isEmpty) {
            return const Center(child: Text('Sin historial disponible'));
          }
          return ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final record = history[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd/MM/yyyy  HH:mm').format(record.fecha),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('Stock: ${record.stockTotal}'),
                      Text('Cantidad cajas: ${record.cantidadCajas}'),
                      Text('Unidad caja: ${record.unidadPorCaja}'),
                      Text('Unidades sueltas: ${record.unidadesSueltas}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
