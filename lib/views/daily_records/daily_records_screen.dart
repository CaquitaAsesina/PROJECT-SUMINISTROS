import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../controllers/daily_record_controller.dart';
import '../../core/config/app_config.dart';
import '../../widgets/date_filter_field.dart';

/// Lista de Registros diarios con edición, eliminación, selección y exportación PDF.
class DailyRecordsScreen extends StatefulWidget {
  const DailyRecordsScreen({super.key});

  @override
  State<DailyRecordsScreen> createState() => _DailyRecordsScreenState();
}

class _DailyRecordsScreenState extends State<DailyRecordsScreen> {
  bool _selectionMode = false;
  final Set<int> _selectedIds = {};

  Future<void> _exportSelected(DailyRecordController controller) async {
    final selectedRecords = controller.records
        .where((record) => _selectedIds.contains(record.id))
        .toList();
    if (selectedRecords.isEmpty) return;

    final path = await controller.exportRecords(selectedRecords);
    if (!mounted) return;

    if (path != null) {
      if (!mounted) return;
      final shouldOpen = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('PDF descargado'),
              content: const Text(
                  'El archivo ya se guardó. ¿Quieres abrirlo ahora?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('No'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Abrir'),
                ),
              ],
            ),
          ) ??
          false;

      if (shouldOpen) {
        await controller.openExportedFile(path);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF exportado en $path')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo exportar el PDF')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DailyRecordController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros diarios'),
        actions: [
          if (_selectionMode)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() {
                _selectionMode = false;
                _selectedIds.clear();
              }),
            ),
          if (_selectionMode)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              onPressed: _selectedIds.isEmpty
                  ? null
                  : () => _exportSelected(controller),
            ),
          if (!_selectionMode)
            IconButton(
              icon: const Icon(Icons.checklist),
              onPressed: () => setState(() => _selectionMode = true),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('registro-nuevo'),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: controller.filterArea,
                    decoration:
                        const InputDecoration(labelText: 'Filtrar por area'),
                    items: AppConfig.areas
                        .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                        .toList(),
                    onChanged: (value) => controller.applyFilters(
                      area: value,
                      date: controller.filterDate,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DateFilterField(
                    selectedDate: controller.filterDate,
                    onChanged: (value) => controller.applyFilters(
                      area: controller.filterArea,
                      date: value,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : controller.records.isEmpty
                    ? const Center(child: Text('Sin registros diarios'))
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: controller.records.length,
                        itemBuilder: (context, index) {
                          final record = controller.records[index];
                          final selected = _selectedIds.contains(record.id);
                          return Card(
                            child: ListTile(
                              leading: _selectionMode
                                  ? Checkbox(
                                      value: selected,
                                      onChanged: (_) {
                                        setState(() {
                                          if (selected) {
                                            _selectedIds.remove(record.id);
                                          } else {
                                            _selectedIds.add(record.id!);
                                          }
                                        });
                                      },
                                    )
                                  : null,
                              title: Text(record.nombre,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              subtitle: Text(
                                '${record.area}  •  ${DateFormat('dd/MM/yyyy HH:mm').format(record.fecha)}\n'
                                'Cantidad: ${record.cantidadProductos}  •  ${record.productos.length} producto(s)',
                              ),
                              isThreeLine: true,
                              onTap: () {
                                if (_selectionMode) {
                                  setState(() {
                                    if (selected) {
                                      _selectedIds.remove(record.id);
                                    } else {
                                      _selectedIds.add(record.id!);
                                    }
                                  });
                                } else {
                                  context.pushNamed('registro-detalle',
                                      extra: record);
                                }
                              },
                              onLongPress: () {
                                setState(() {
                                  _selectionMode = true;
                                  _selectedIds.add(record.id!);
                                });
                              },
                              trailing: _selectionMode
                                  ? null
                                  : PopupMenuButton<String>(
                                      onSelected: (value) async {
                                        if (value == 'editar') {
                                          if (!mounted) return;
                                          await context.pushNamed(
                                              'registro-editar',
                                              extra: record);
                                          if (!mounted) return;
                                          await controller.refresh();
                                        } else if (value == 'eliminar' &&
                                            record.id != null) {
                                          try {
                                            await controller
                                                .deleteRecord(record.id!);
                                            if (!mounted) return;
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  content: Text(
                                                      'Registro eliminado')),
                                            );
                                          } catch (e) {
                                            if (!mounted) return;
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                  content: Text(
                                                      'No se pudo eliminar: $e')),
                                            );
                                          }
                                        }
                                      },
                                      itemBuilder: (context) => [
                                        const PopupMenuItem(
                                            value: 'editar',
                                            child: Text('Editar')),
                                        const PopupMenuItem(
                                            value: 'eliminar',
                                            child: Text('Eliminar')),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
