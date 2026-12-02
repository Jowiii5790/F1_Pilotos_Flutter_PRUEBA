import 'package:flutter/material.dart';

import '../models/piloto.dart';

class FotoPiloto extends StatelessWidget {
  const FotoPiloto({
    required this.piloto,
    this.radio = 30,
    super.key,
  });

  final Piloto piloto;
  final double radio;

  @override
  Widget build(BuildContext context) {
    final color = _colorEquipo(piloto.teamColour);

    return Container(
      width: radio * 2,
      height: radio * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF292B33),
        border: Border.all(color: color, width: 2),
      ),
      child: ClipOval(
        child: piloto.headshotUrl == null
            ? _iniciales(color)
            : Image.network(
                piloto.headshotUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _iniciales(color),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return _iniciales(color);
                },
              ),
      ),
    );
  }

  Widget _iniciales(Color color) {
    return Center(
      child: Text(
        piloto.nameAcronym,
        style: TextStyle(
          color: Colors.white,
          fontSize: radio * 0.38,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

Color _colorEquipo(String hex) {
  final valor = hex.replaceAll('#', '');
  try {
    return Color(int.parse('FF$valor', radix: 16));
  } catch (_) {
    return const Color(0xFFE10600);
  }
}
