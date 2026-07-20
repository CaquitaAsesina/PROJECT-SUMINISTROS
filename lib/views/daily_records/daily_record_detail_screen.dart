import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/daily_record_model.dart';

/// Vista de detalle de un registro diario: nombre, area, fecha, hora
/// y la lista de productos seleccionados.
class DailyRecordDetailScreen extends StatelessWidget {
  final DailyRecordModel record;

  const DailyRecordDetailScreen({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(record.nombre)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _InfoRow(label: 'Nombre', value: record.nombre),
          _InfoRow(label: 'Area', value: record.area),
          _InfoRow(
              label: 'Cantidad',
              value: '${record.cantidadProductos} producto(s)'),
          if (record.sourceLocation != null &&
              record.sourceLocation!.isNotEmpty)
            _InfoRow(label: 'Origen', value: record.sourceLocation!),
          _InfoRow(
              label: 'Fecha',
              value: DateFormat('dd/MM/yyyy').format(record.fecha)),
          _InfoRow(
              label: 'Hora', value: DateFormat('HH:mm').format(record.fecha)),
          const SizedBox(height: 16),
          Text('Productos seleccionados',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...record.productos.map(
            (p) => Card(
              child: ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: Text(p.name)),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
              width: 80,
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
