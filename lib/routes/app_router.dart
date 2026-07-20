import 'package:go_router/go_router.dart';
import '../views/home/home_screen.dart';
import '../views/locations/locations_screen.dart';
import '../views/locations/location_detail_screen.dart';
import '../views/locations/product_history_screen.dart';
import '../views/daily_records/daily_records_screen.dart';
import '../views/daily_records/daily_record_form_screen.dart';
import '../views/daily_records/daily_record_detail_screen.dart';
import '../models/daily_record_model.dart';

/// Configuracion central de navegacion con GoRouter.
/// Mantener las rutas aqui facilita agregar pantallas nuevas
/// sin tocar la logica de negocio.
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/ubicaciones',
        name: 'ubicaciones',
        builder: (context, state) => const LocationsScreen(),
      ),
      GoRoute(
        path: '/ubicaciones/detalle',
        name: 'ubicacion-detalle',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return LocationDetailScreen(
            locationCode: extra['locationCode'] as String,
            pasillo: extra['pasillo'] as int,
            bahia: extra['bahia'] as int,
            nivel: extra['nivel'] as int,
            posicion: extra['posicion'] as int,
          );
        },
      ),
      GoRoute(
        path: '/ubicaciones/historial',
        name: 'producto-historial',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return ProductHistoryScreen(
            locationCode: extra['locationCode'] as String,
            productId: extra['productId'] as int,
            productName: extra['productName'] as String,
          );
        },
      ),
      GoRoute(
        path: '/registros',
        name: 'registros',
        builder: (context, state) => const DailyRecordsScreen(),
      ),
      GoRoute(
        path: '/registros/nuevo',
        name: 'registro-nuevo',
        builder: (context, state) => const DailyRecordFormScreen(),
      ),
      GoRoute(
        path: '/registros/detalle',
        name: 'registro-detalle',
        builder: (context, state) {
          final record = state.extra as DailyRecordModel;
          return DailyRecordDetailScreen(record: record);
        },
      ),
      GoRoute(
        path: '/registros/editar',
        name: 'registro-editar',
        builder: (context, state) {
          final record = state.extra as DailyRecordModel;
          return DailyRecordFormScreen(existing: record);
        },
      ),
    ],
  );
}
