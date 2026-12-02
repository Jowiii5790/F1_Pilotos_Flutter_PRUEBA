import 'package:flutter_test/flutter_test.dart';
import 'package:f1_pilotos/models/piloto.dart';

void main() {
  group('Piloto.fromJson', () {
    test('convierte los campos principales de la respuesta JSON', () {
      final piloto = Piloto.fromJson({
        'driver_number': 4,
        'first_name': 'Lando',
        'last_name': 'Norris',
        'team_name': 'McLaren',
        'name_acronym': 'NOR',
        'team_colour': 'F47600',
        'headshot_url': 'https://example.com/piloto.png',
      });

      expect(piloto.driverNumber, 4);
      expect(piloto.nombreCompleto, 'Lando Norris');
      expect(piloto.teamName, 'McLaren');
      expect(piloto.nameAcronym, 'NOR');
      expect(piloto.headshotUrl, 'https://example.com/piloto.png');
    });

    test('utiliza una foto vacia si la API devuelve null', () {
      final piloto = Piloto.fromJson({
        'driver_number': 7,
        'first_name': 'Piloto',
        'last_name': 'Prueba',
        'team_name': 'Equipo',
        'name_acronym': 'PPR',
        'team_colour': 'E10600',
        'headshot_url': null,
      });

      expect(piloto.headshotUrl, isNull);
    });
  });
}
