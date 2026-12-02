class Piloto {
  Piloto({
    required this.driverNumber,
    required this.firstName,
    required this.lastName,
    required this.teamName,
    required this.nameAcronym,
    required this.teamColour,
    this.headshotUrl,
    this.valoracion = 10,
  });

  final int driverNumber;
  final String firstName;
  final String lastName;
  final String teamName;
  final String nameAcronym;
  final String teamColour;
  final String? headshotUrl;
  double valoracion;

  String get nombreCompleto => '$firstName $lastName'.trim();

  factory Piloto.fromJson(Map<String, dynamic> json) {
    final numero = int.tryParse('${json['driver_number'] ?? ''}') ?? 0;

    return Piloto(
      driverNumber: numero,
      firstName: '${json['first_name'] ?? 'Nombre'}',
      lastName: '${json['last_name'] ?? 'desconocido'}',
      teamName: '${json['team_name'] ?? 'Equipo sin datos'}',
      nameAcronym: '${json['name_acronym'] ?? 'F1'}',
      teamColour: '${json['team_colour'] ?? 'E10600'}',
      headshotUrl: json['headshot_url'] is String &&
              (json['headshot_url'] as String).isNotEmpty
          ? json['headshot_url'] as String
          : null,
    );
  }

  factory Piloto.creadoManualmente({
    required int numero,
    required String nombre,
    required String apellido,
    required String equipo,
    String? foto,
  }) {
    final iniciales = (nombre.isNotEmpty ? nombre[0] : 'F') +
        (apellido.isNotEmpty ? apellido[0] : '1');

    return Piloto(
      driverNumber: numero,
      firstName: nombre,
      lastName: apellido,
      teamName: equipo,
      nameAcronym: iniciales.toUpperCase(),
      teamColour: 'E10600',
      headshotUrl: foto == null || foto.isEmpty ? null : foto,
    );
  }
}
