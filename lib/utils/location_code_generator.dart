/// Utilidad para generar y formatear el codigo visible de una ubicacion.
/// Formato: SUM 01 002 01 01  (prefijo, pasillo, bahia, nivel, posicion)
class LocationCodeGenerator {
  LocationCodeGenerator._();

  static String build({
    required String prefix,
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) {
    return '$prefix '
        '${pasillo.toString().padLeft(2, '0')} '
        '${bahia.toString().padLeft(3, '0')} '
        '${nivel.toString().padLeft(2, '0')} '
        '${posicion.toString().padLeft(2, '0')}';
  }

  /// Version sin espacios, usada como clave interna para guardar en BD.
  static String buildKey({
    required String prefix,
    required int pasillo,
    required int bahia,
    required int nivel,
    required int posicion,
  }) {
    return '$prefix-'
        '${pasillo.toString().padLeft(2, '0')}-'
        '${bahia.toString().padLeft(3, '0')}-'
        '${nivel.toString().padLeft(2, '0')}-'
        '${posicion.toString().padLeft(2, '0')}';
  }
}
