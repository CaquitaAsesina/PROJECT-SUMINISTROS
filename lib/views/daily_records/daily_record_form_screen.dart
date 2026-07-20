import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/daily_record_controller.dart';
import '../../controllers/product_controller.dart';
import '../../core/config/app_config.dart';
import '../../models/daily_record_model.dart';
import '../../utils/validators.dart';

/// Formulario para crear o editar un registro diario.
class DailyRecordFormScreen extends StatefulWidget {
  final DailyRecordModel? existing;

  const DailyRecordFormScreen({super.key, this.existing});

  @override
  State<DailyRecordFormScreen> createState() => _DailyRecordFormScreenState();
}

class _DailyRecordFormScreenState extends State<DailyRecordFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombreController;
  late final TextEditingController _cantidadController;
  String? _area;
  String? _selectedSourceLocation;
  final Set<int> _selectedProductIds = {};

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nombreController = TextEditingController(text: existing?.nombre ?? '');
    _cantidadController = TextEditingController(
      text: (existing?.cantidadProductos ?? 0) > 0
          ? '${existing!.cantidadProductos}'
          : '',
    );
    _area = existing?.area;
    _selectedSourceLocation = existing?.sourceLocation;
    if (existing != null) {
      _selectedProductIds
          .addAll(existing.productos.map((p) => p.id!).whereType<int>());
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedProductIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona al menos un producto')),
      );
      return;
    }
    final cantidad = int.tryParse(_cantidadController.text.trim());
    if (cantidad == null || cantidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa una cantidad válida mayor a 0')),
      );
      return;
    }

    final controller = context.read<DailyRecordController>();
    bool success;
    if (_isEditing) {
      success = await controller.updateRecord(
        id: widget.existing!.id!,
        nombre: _nombreController.text,
        area: _area!,
        cantidadProductos: cantidad,
        sourceLocation: _selectedSourceLocation?.trim().isEmpty ?? true
            ? null
            : _selectedSourceLocation!.trim(),
        productIds: _selectedProductIds.toList(),
      );
    } else {
      success = await controller.createRecord(
        nombre: _nombreController.text,
        area: _area!,
        cantidadProductos: cantidad,
        sourceLocation: _selectedSourceLocation?.trim().isEmpty ?? true
            ? null
            : _selectedSourceLocation!.trim(),
        productIds: _selectedProductIds.toList(),
      );
    }

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductController>().products;
    final controller = context.watch<DailyRecordController>();

    return Scaffold(
      appBar: AppBar(
          title: Text(
              _isEditing ? 'Editar registro diario' : 'Nuevo registro diario')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => Validators.required(v, field: 'El nombre'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cantidadController,
              decoration:
                  const InputDecoration(labelText: 'Cantidad de productos'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final value = int.tryParse((v ?? '').trim());
                if (value == null || value <= 0) {
                  return 'Ingresa una cantidad mayor a 0';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _area,
              decoration: const InputDecoration(labelText: 'Area'),
              items: AppConfig.areas
                  .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                  .toList(),
              onChanged: (value) => setState(() => _area = value),
              validator: (v) => v == null ? 'Selecciona un area' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedSourceLocation,
              decoration:
                  const InputDecoration(labelText: 'Ubicación de origen'),
              items: [
                const DropdownMenuItem<String>(
                    value: null, child: Text('Sin origen')),
                ...controller.sourceLocations.map(
                  (location) => DropdownMenuItem<String>(
                      value: location, child: Text(location)),
                ),
              ],
              onChanged: (value) =>
                  setState(() => _selectedSourceLocation = value),
            ),
            const SizedBox(height: 20),
            Text('Productos', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ...products.map((product) {
              final selected = _selectedProductIds.contains(product.id);
              return CheckboxListTile(
                title: Text(product.name),
                value: selected,
                onChanged: (checked) {
                  setState(() {
                    if (checked == true) {
                      _selectedProductIds.add(product.id!);
                    } else {
                      _selectedProductIds.remove(product.id);
                    }
                  });
                },
              );
            }),
            const SizedBox(height: 24),
            ElevatedButton(
                onPressed: _submit,
                child: Text(_isEditing ? 'Guardar cambios' : 'Guardar')),
          ],
        ),
      ),
    );
  }
}
