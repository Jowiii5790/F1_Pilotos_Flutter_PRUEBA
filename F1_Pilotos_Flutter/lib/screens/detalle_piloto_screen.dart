import 'package:flutter/material.dart';

import '../models/piloto.dart';
import '../widgets/foto_piloto.dart';

class DetallePilotoScreen extends StatefulWidget {
  const DetallePilotoScreen({required this.piloto, super.key});

  final Piloto piloto;

  @override
  State<DetallePilotoScreen> createState() => _DetallePilotoScreenState();
}

class _DetallePilotoScreenState extends State<DetallePilotoScreen> {
  late double _valoracion;

  @override
  void initState() {
    super.initState();
    _valoracion = widget.piloto.valoracion;
  }

  @override
  Widget build(BuildContext context) {
    final piloto = widget.piloto;

    return Scaffold(
      appBar: AppBar(title: const Text('FICHA DEL PILOTO')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 26),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF292B33), Color(0xFF17191F)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: const Color(0xFF383A44)),
                ),
                child: Column(
                  children: [
                    FotoPiloto(piloto: piloto, radio: 76),
                    const SizedBox(height: 18),
                    Text(
                      '#${piloto.driverNumber}  ${piloto.nameAcronym}',
                      style: const TextStyle(
                        color: Color(0xFFE10600),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      piloto.nombreCompleto,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      piloto.teamName,
                      style: const TextStyle(color: Colors.white60, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _dato('DORSAL', '#${piloto.driverNumber}'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _dato('SIGLAS', piloto.nameAcronym),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _dato('ESCUDERIA', piloto.teamName, anchoCompleto: true),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B1D24),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF30323B)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'MI VALORACION',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Que nota le darias a este piloto?',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Icon(Icons.star, color: Color(0xFFFFC857), size: 27),
                        const SizedBox(width: 7),
                        Text(
                          _valoracion.toStringAsFixed(0),
                          style: const TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Text(
                          ' / 10',
                          style: TextStyle(color: Colors.white54, fontSize: 15),
                        ),
                      ],
                    ),
                    Slider(
                      value: _valoracion,
                      min: 0,
                      max: 10,
                      divisions: 10,
                      activeColor: const Color(0xFFE10600),
                      onChanged: (valor) => setState(() => _valoracion = valor),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => Navigator.pop(context, _valoracion),
                        icon: const Icon(Icons.save_outlined),
                        label: const Text('GUARDAR VALORACION'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFE10600),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dato(String etiqueta, String valor, {bool anchoCompleto = false}) {
    return Container(
      width: anchoCompleto ? double.infinity : null,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1D24),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF30323B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            etiqueta,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            valor,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
