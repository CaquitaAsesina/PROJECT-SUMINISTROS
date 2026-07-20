/// Configuracion estructural de las ubicaciones del almacen.
/// Cambiar estos numeros ajusta automaticamente toda la jerarquia
/// Pasillo -> Bahia -> Nivel -> Posicion en toda la app.
class AppConfig {
  AppConfig._();

  /// Prefijo usado en el codigo de ubicacion. Ej: SUM 01 002 01 01
  static const String locationPrefix = 'SUM';

  /// Cantidad de pasillos disponibles (numerados desde 1).
  static const int totalPasillos = 2;

  /// Bahia inicial y final por pasillo.
  /// El pasillo 01 usa 002..012 y el pasillo 02 usa 001, 003..012.
  static const int bahiaInicioPasillo01 = 2;
  static const int bahiaFinPasillo01 = 12;
  static const int bahiaInicioPasillo02 = 1;
  static const int bahiaFinPasillo02 = 12;

  static List<int> bahiasPorPasillo(int pasillo) {
    if (pasillo == 1) {
      return List<int>.generate(
        bahiaFinPasillo01 - bahiaInicioPasillo01 + 1,
        (index) => bahiaInicioPasillo01 + index,
      );
    }

    return [
      bahiaInicioPasillo02,
      for (var bahia = 3; bahia <= bahiaFinPasillo02; bahia++) bahia,
    ];
  }

  /// Cantidad de niveles por bahia.
  static const int totalNiveles = 4;

  /// Cantidad de posiciones por nivel.
  static const int totalPosiciones = 2;

  /// Areas disponibles para el modulo de Registros diarios.
  static const List<String> areas = [
    'Decantig',
    'Procesing',
    'Order Start',
    'Lavanderia',
    'Importados',
    'Mezanine',
    'Logistica Inversa',
    'Despacho',
    'Recepcion',
  ];

  /// Catalogo inicial de productos sugeridos (el usuario puede agregar mas).
  static const List<String> productosIniciales = [
    'CINTA RIBBON CERA 02 110MM x 450MTS',
    'ETIQUETA PTT AMARILLO 10 16X7 62CMx2MLL',
    'STRETCH FILM TRANSPARENTE 18x15x2 50 KG',
    'ZUNCHO PP A 12x055 BLANCO 3000M',
    'ETIQUETA PTT BLANCA 10 16X5 08CMx2 5MLL',
    'ETIQUETA PTT FRAGIL 5 79X17 78CMx0 5MLL',
    'BOLSA PEAD NATURAL 15X20X 1 1 100 UND',
    'ETIQUETA PTT BLANCO 10 16X7 62CM x 2MLL',
    'BOLSA DE BURBUPACK 07 X 10 CM',
    'BURBUSOL 0 50M X 100 MTS',
    'CINTA EMBAL 72MMx100M SELLO GARANT TRANS',
    'BOLSA PEAD NATURAL 40X40 5X 1 1100UND',
    'ETIQUETA PTT ANARANJADO10 16X7 62CMx2MLL',
    'ETIQUETA PTT CELESTE 10 16X7 62CM x 2MLL',
    'ETIQUETA PTT VERDE 10 16X7 62CM x 2MLL',
    'ETIQUETA PP OMT 5 08X5 08CM x 7MLL',
    'CINTA RIBBON MIXTA 04 110MM x 450MTS',
    'ETIQUETA PP OMT 8 99X10 16CM x 3 7MLL',
    'PEGAMENTO ADHESIVO HENKEL TECHN CJA19KG',
    'CAJAS DE CARTON FONDO AUTOARMABLE',
    'LAMINA RETRACTIL CYL 740 MM x 50KG',
    'REPUESTO CUCHILLAS SKB 2 5B',
    'CAJA DE CARTON H CT554 43X43X40 5 CF',
    'PRECINTO ARMORLOCK 1000 UNDS',
    'GEL PACK REFRIGERANTE 500GR CAJAX36UND',
    'GUIA DE REMISION PRE IMPRESA 1470 PQX500',
    'GUIA DE REMISION PRE IMPRESA 1507 PQX500',
    'GUIA DE REMISION PRE IMPRESA 1460 PQX500',
    'GUIA DE REMISION PRE IMPRESA 0008 PQX500',
    'GUIA DE REMISION PRE IMPRESA 0007 PQX500',
    'DISPENSADOR DE CINTA EMBALAJE 3',
    'GEL PACK REFRIGERANTE 250GR CAJAX70UND',
    'REPUESTO CUCHILLAS SKB 10 10B',
    'ETIQUETA PTT ROSADO 10 16X7 62CM x 2MLL',
    'CUCHILLA SK10',
    'ETIQUETA DTB BLANCA 8 99X10 16CMx1 5MLL',
    'CUCHILLA SK9',
    'CAJAS DE CARTON TAPA AUTOARMABLE',
    'SEPARADOR DE CARTON CT563 LA 28X17 5CM',
    'SEPARADOR DE CARTON CT563 LB 36 5X17 5CM',
    'TAPA DE CARTON CT563 36 5X28 3CM',
    'SEPARADOR DE CARTON CT557 LB 24 5X14CM',
    'TAPA DE CARTON CT557 24X20CM',
    'SEPARADOR DE CARTON CT554 36X27CM',
    'SEPARADOR DE CARTON CT557 LA 20 5X14CM',
    'TAPA DE CARTON CT554 36X36CM',
    'TAPA AUTOARMABLE 1 121B',
    'FONDO AUTOARMABLE 511C',
  ];
}
