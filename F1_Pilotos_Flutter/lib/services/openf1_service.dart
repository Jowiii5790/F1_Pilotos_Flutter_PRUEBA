import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/piloto.dart';

class OpenF1Service {
  static const String _url =
      'https://api.openf1.org/v1/drivers?session_key=latest';

  Future<List<Piloto>> obtenerPilotos() async {
    final respuesta = await http
        .get(
          Uri.parse(_url),
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 15));

    if (respuesta.statusCode != 200) {
      throw Exception(
        'La API ha respondido con el codigo ${respuesta.statusCode}.',
      );
    }

    final dynamic datos = jsonDecode(utf8.decode(respuesta.bodyBytes));
    if (datos is! List) {
      throw const FormatException('La respuesta de la API no es una lista.');
    }

    final pilotos = datos
        .whereType<Map<String, dynamic>>()
        .map(Piloto.fromJson)
        .where((piloto) => piloto.driverNumber > 0)
        .toList();

    pilotos.sort((a, b) => a.driverNumber.compareTo(b.driverNumber));
    return pilotos;
  }
}
