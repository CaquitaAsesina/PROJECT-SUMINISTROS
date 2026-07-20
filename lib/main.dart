import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/database/app_database.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_router.dart';

import 'repositories/product_repository.dart';
import 'repositories/location_repository.dart';
import 'repositories/daily_record_repository.dart';

import 'services/product_service.dart';
import 'services/location_service.dart';
import 'services/daily_record_service.dart';

import 'controllers/product_controller.dart';
import 'controllers/location_controller.dart';
import 'controllers/daily_record_controller.dart';

import 'core/config/app_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();
  await _seedInitialProducts(database);

  runApp(SuministrosApp(database: database));
}

/// Inserta el catalogo inicial de productos sugerido si la tabla
/// esta vacia, para que la app no arranque sin datos de ejemplo.
Future<void> _seedInitialProducts(AppDatabase database) async {
  final repository = ProductRepository(database);
  await repository.syncConfiguredProducts(AppConfig.productosIniciales);
}

class SuministrosApp extends StatelessWidget {
  final AppDatabase database;

  const SuministrosApp({super.key, required this.database});

  @override
  Widget build(BuildContext context) {
    // Inyeccion de dependencias manual: Database -> Repository -> Service -> Controller.
    // Esto mantiene cada capa desacoplada de la anterior (arquitectura limpia).
    final productRepository = ProductRepository(database);
    final locationRepository = LocationRepository(database);
    final dailyRecordRepository = DailyRecordRepository(database);

    final productService = ProductService(productRepository);
    final locationService = LocationService(locationRepository);
    final dailyRecordService = DailyRecordService(dailyRecordRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => ProductController(productService)),
        ChangeNotifierProvider(
            create: (_) => LocationController(locationService)),
        ChangeNotifierProvider(
            create: (_) => DailyRecordController(dailyRecordService)),
      ],
      child: MaterialApp.router(
        title: 'Suministros',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
