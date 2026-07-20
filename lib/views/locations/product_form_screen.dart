import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../controllers/location_controller.dart';
import '../../controllers/product_controller.dart';
import '../../models/location_record_model.dart';
import '../../utils/validators.dart';
import '../../widgets/product_dropdown_field.dart';

/// Formulario para registrar o editar un producto dentro de una ubicacion.
/// La fecha se genera automaticamente y no es editable.
class ProductFormScreen extends StatefulWidget {
  final String locationCode;
  final int pasillo;
  final int bahia;
  final int nivel;
  final int posicion;
  final LocationRecordModel? existing;

  const ProductFormScreen({
    super.key,
    required this.locationCode,
    required this.pasillo,
    required this.bahia,
    required this.nivel,
    required this.posicion,
    this.existing,
  });

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  int? _productId;
  late final TextEditingController _stockController;
  late final TextEditingController _cajasController;
  late final TextEditingController _unidadPorCajaController;
  late final TextEditingController _sueltasController;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _productId = existing?.product.id;
    _stockController =
        TextEditingController(text: existing?.stockTotal.toString() ?? '');
    _cajasController =
        TextEditingController(text: existing?.cantidadCajas.toString() ?? '');
    _unidadPorCajaController =
        TextEditingController(text: existing?.unidadPorCaja.toString() ?? '');
    _sueltasController =
        TextEditingController(text: existing?.unidadesSueltas.toString() ?? '');
  }

  @override
  void dispose() {
    _stockController.dispose();
    _cajasController.dispose();
    _unidadPorCajaController.dispose();
    _sueltasController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _productId == null) return;

    final locationController = context.read<LocationController>();
    final stock = int.parse(_stockController.text);
    final cajas = int.parse(_cajasController.text);
    final unidadPorCaja = int.parse(_unidadPorCajaController.text);
    final sueltas = int.parse(_sueltasController.text);

    bool success;
    if (_isEditing) {
      success = await locationController.updateRecord(
        locationCode: widget.locationCode,
        id: widget.existing!.id!,
        productId: _productId!,
        stockTotal: stock,
        cantidadCajas: cajas,
        unidadPorCaja: unidadPorCaja,
        unidadesSueltas: sueltas,
      );
    } else {
      success = await locationController.createRecord(
        locationCode: widget.locationCode,
        pasillo: widget.pasillo,
        bahia: widget.bahia,
        nivel: widget.nivel,
        posicion: widget.posicion,
        productId: _productId!,
        stockTotal: stock,
        cantidadCajas: cajas,
        unidadPorCaja: unidadPorCaja,
        unidadesSueltas: sueltas,
      );
    }

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductController>().products;
    final now = DateFormat('dd/MM/yyyy  HH:mm').format(DateTime.now());

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditing ? 'Editar producto' : 'Registrar producto',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text('Fecha: $now',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 16),
              ProductDropdownField(
                products: products,
                selectedProductId: _productId,
                onChanged: (value) => setState(() => _productId = value),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _stockController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stock total'),
                validator: (v) =>
                    Validators.positiveInteger(v, field: 'Stock total'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cajasController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: 'Cantidad de cajas'),
                validator: (v) =>
                    Validators.positiveInteger(v, field: 'Cantidad de cajas'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _unidadPorCajaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Unidad por caja'),
                validator: (v) =>
                    Validators.positiveInteger(v, field: 'Unidad por caja'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _sueltasController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: 'Unidades sueltas'),
                validator: (v) =>
                    Validators.positiveInteger(v, field: 'Unidades sueltas'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: Text(_isEditing ? 'Guardar cambios' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
