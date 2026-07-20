import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../controllers/location_controller.dart';
import '../../controllers/product_controller.dart';
import '../../models/location_record_model.dart';
import '../../widgets/product_stock_card.dart';
import '../../widgets/product_dropdown_field.dart';
import '../../widgets/date_filter_field.dart';
import 'product_form_screen.dart';

/// Pantalla exclusiva de una ubicacion (ej: SUM 01 002 01 01).
/// Muestra unicamente los productos almacenados en esa posicion,
/// con CRUD completo y buscadores combinables por producto y fecha.
class LocationDetailScreen extends StatefulWidget {
  final String locationCode;
  final int pasillo;
  final int bahia;
  final int nivel;
  final int posicion;

  const LocationDetailScreen({
    super.key,
    required this.locationCode,
    required this.pasillo,
    required this.bahia,
    required this.nivel,
    required this.posicion,
  });

  @override
  State<LocationDetailScreen> createState() => _LocationDetailScreenState();
}

class _LocationDetailScreenState extends State<LocationDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationController>().loadLocation(widget.locationCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationController = context.watch<LocationController>();
    final productController = context.watch<ProductController>();
    final displayCode = locationController.buildDisplayCode(
      pasillo: widget.pasillo,
      bahia: widget.bahia,
      nivel: widget.nivel,
      posicion: widget.posicion,
    );

    return Scaffold(
      appBar: AppBar(title: Text(displayCode)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: ProductDropdownField(
                    products: productController.products,
                    selectedProductId: locationController.filterProductId,
                    label: 'Filtrar por producto',
                    onChanged: (value) => locationController.applyFilters(
                      locationCode: widget.locationCode,
                      productId: value,
                      date: locationController.filterDate,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DateFilterField(
                    selectedDate: locationController.filterDate,
                    label: 'Filtrar por fecha',
                    onChanged: (value) => locationController.applyFilters(
                      locationCode: widget.locationCode,
                      productId: locationController.filterProductId,
                      date: value,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (locationController.filterProductId != null ||
                    locationController.filterDate != null)
                  TextButton.icon(
                    onPressed: () =>
                        locationController.clearFilters(widget.locationCode),
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Limpiar'),
                  ),
              ],
            ),
          ),
          Expanded(
            child: locationController.isLoading
                ? const Center(child: CircularProgressIndicator())
                : locationController.records.isEmpty
                    ? const Center(
                        child:
                            Text('Sin productos registrados en esta ubicacion'))
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: locationController.records.length,
                        itemBuilder: (context, index) {
                          final record = locationController.records[index];
                          return ProductStockCard(
                            record: record,
                            onTap: () =>
                                context.pushNamed('producto-historial', extra: {
                              'locationCode': widget.locationCode,
                              'productId': record.product.id,
                              'productName': record.product.name,
                            }),
                            onEdit: () => _openForm(context, existing: record),
                            onDelete: () => _confirmDelete(context, record),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, {LocationRecordModel? existing}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => ProductFormScreen(
        locationCode: widget.locationCode,
        pasillo: widget.pasillo,
        bahia: widget.bahia,
        nivel: widget.nivel,
        posicion: widget.posicion,
        existing: existing,
      ),
    );
  }

  void _confirmDelete(BuildContext context, LocationRecordModel record) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Eliminar registro'),
        content: Text('¿Eliminar el registro de "${record.product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context
                  .read<LocationController>()
                  .deleteRecord(widget.locationCode, record.id!);
              Navigator.pop(dialogContext);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
