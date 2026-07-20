import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../controllers/location_controller.dart';
import '../../core/config/app_config.dart';

/// Pantalla de Ubicaciones. Muestra la jerarquia completa:
/// Pasillo -> Bahia -> Nivel -> Posicion, usando ExpansionTile anidados.
/// Al tocar una posicion se navega a la pantalla exclusiva de esa ubicacion.
class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LocationController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Ubicaciones')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: AppConfig.totalPasillos,
        itemBuilder: (context, pasilloIndex) {
          final pasillo = pasilloIndex + 1;
          return ExpansionTile(
            title: Text(
              'Pasillo ${pasillo.toString().padLeft(2, '0')}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            children: List.generate(
              AppConfig.bahiasPorPasillo(pasillo).length,
              (bahiaIndex) {
                final bahia = AppConfig.bahiasPorPasillo(pasillo)[bahiaIndex];
                return Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: ExpansionTile(
                    title: Text('Bahia ${bahia.toString().padLeft(3, '0')}'),
                    children:
                        List.generate(AppConfig.totalNiveles, (nivelIndex) {
                      final nivel = nivelIndex + 1;
                      return Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: ExpansionTile(
                          title:
                              Text('Nivel ${nivel.toString().padLeft(2, '0')}'),
                          children: List.generate(AppConfig.totalPosiciones,
                              (posIndex) {
                            final posicion = posIndex + 1;
                            final displayCode = controller.buildDisplayCode(
                              pasillo: pasillo,
                              bahia: bahia,
                              nivel: nivel,
                              posicion: posicion,
                            );
                            return ListTile(
                              contentPadding:
                                  const EdgeInsets.only(left: 40, right: 16),
                              leading: const Icon(Icons.location_on_outlined),
                              title: Text(
                                  'Posicion ${posicion.toString().padLeft(2, '0')}'),
                              subtitle: Text(displayCode),
                              onTap: () {
                                final key = controller.buildKey(
                                  pasillo: pasillo,
                                  bahia: bahia,
                                  nivel: nivel,
                                  posicion: posicion,
                                );
                                context.pushNamed('ubicacion-detalle', extra: {
                                  'locationCode': key,
                                  'pasillo': pasillo,
                                  'bahia': bahia,
                                  'nivel': nivel,
                                  'posicion': posicion,
                                });
                              },
                            );
                          }),
                        ),
                      );
                    }),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
