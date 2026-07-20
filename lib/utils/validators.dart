/// Validadores reutilizables para formularios de la app.
class Validators {
  Validators._();

  static String? required(String? value, {String field = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$field es obligatorio';
    }
    return null;
  }

  static String? positiveInteger(String? value, {String field = 'El valor'}) {
    if (value == null || value.trim().isEmpty) {
      return '$field es obligatorio';
    }
    final parsed = int.tryParse(value);
    if (parsed == null) {
      return '$field debe ser un numero entero';
    }
    if (parsed < 0) {
      return '$field no puede ser negativo';
    }
    return null;
  }
}
