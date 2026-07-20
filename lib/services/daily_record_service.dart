import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/daily_record_model.dart';
import '../repositories/daily_record_repository.dart';

/// Capa de servicio para Registros diarios.
class DailyRecordService {
  final DailyRecordRepository _repository;

  DailyRecordService(this._repository);

  Future<List<DailyRecordModel>> getAll({DateTime? date, String? area}) {
    return _repository.getAll(date: date, area: area);
  }

  Future<List<String>> getAvailableSourceLocations() {
    return _repository.getAvailableSourceLocations();
  }

  /// Crea un registro diario. Requiere nombre, area y al menos un producto.
  Future<void> createDailyRecord({
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre es obligatorio');
    }
    if (productIds.isEmpty) {
      throw ArgumentError('Debe seleccionar al menos un producto');
    }
    if (cantidadProductos <= 0) {
      throw ArgumentError('La cantidad de productos debe ser mayor a 0');
    }
    await _repository.create(
      nombre: nombre.trim(),
      area: area,
      cantidadProductos: cantidadProductos,
      sourceLocation: sourceLocation,
      productIds: productIds,
    );
  }

  Future<void> updateDailyRecord({
    required int id,
    required String nombre,
    required String area,
    required int cantidadProductos,
    String? sourceLocation,
    required List<int> productIds,
  }) async {
    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre es obligatorio');
    }
    if (productIds.isEmpty) {
      throw ArgumentError('Debe seleccionar al menos un producto');
    }
    if (cantidadProductos <= 0) {
      throw ArgumentError('La cantidad de productos debe ser mayor a 0');
    }
    await _repository.update(
      id: id,
      nombre: nombre.trim(),
      area: area,
      cantidadProductos: cantidadProductos,
      sourceLocation: sourceLocation,
      productIds: productIds,
    );
  }

  Future<String> exportRecords(List<DailyRecordModel> records) async {
    final pdf = pw.Document();
    final fileName =
        'registros_diarios_${DateTime.now().millisecondsSinceEpoch}.pdf';

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Registros diarios',
                style:
                    pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 12),
            ...records.map((record) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(record.nombre,
                          style: pw.TextStyle(
                              fontSize: 16, fontWeight: pw.FontWeight.bold)),
                      pw.Text('Área: ${record.area}'),
                      pw.Text(
                          'Cantidad de productos: ${record.cantidadProductos}'),
                      if (record.sourceLocation != null &&
                          record.sourceLocation!.isNotEmpty)
                        pw.Text('Origen: ${record.sourceLocation}'),
                      pw.Text(
                          'Fecha: ${DateFormat('dd/MM/yyyy HH:mm').format(record.fecha)}'),
                      pw.Text(
                          'Productos: ${record.productos.map((p) => p.name).join(', ')}'),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );

    final bytes = await pdf.save();

    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, fileName));
    await file.writeAsBytes(bytes);

    final downloadsDir = await getDownloadsDirectory();
    if (downloadsDir != null) {
      final downloadsFile = File(p.join(downloadsDir.path, fileName));
      await downloadsFile.writeAsBytes(bytes);
      return downloadsFile.path;
    }

    return file.path;
  }

  Future<void> openExportedFile(String filePath) async {
    final fileUri = Uri.file(filePath).toString();

    if (Platform.isWindows) {
      await Process.run('cmd', ['/c', 'start', '', fileUri]);
      return;
    }

    if (Platform.isMacOS) {
      await Process.run('open', [fileUri]);
      return;
    }

    if (Platform.isLinux) {
      await Process.run('xdg-open', [fileUri]);
    }
  }

  Future<void> deleteDailyRecord(int id) => _repository.delete(id);
}
