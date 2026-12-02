import 'package:flutter/material.dart';

import '../models/piloto.dart';
import '../services/openf1_service.dart';
import '../widgets/foto_piloto.dart';
import 'alta_piloto_screen.dart';
import 'detalle_piloto_screen.dart';

class ListaPilotosScreen extends StatefulWidget {
  const ListaPilotosScreen({super.key});

  @override
  State<ListaPilotosScreen> createState() => _ListaPilotosScreenState();
}

class _ListaPilotosScreenState extends State<ListaPilotosScreen> {
  final OpenF1Service _servicio = OpenF1Service();
  final TextEditingController _buscador = TextEditingController();
  final List<Piloto> _pilotos = [];
  bool _cargando = true;
  String? _error;
  String _textoBusqueda = '';

  @override
  void initState() {
    super.initState();
    _cargarPilotos();
  }

  @override
  void dispose() {
    _buscador.dispose();
    super.dispose();
  }

  Future<void> _cargarPilotos() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final datos = await _servicio.obtenerPilotos();
      if (!mounted) return;
      setState(() {
        _pilotos
          ..clear()
          ..addAll(datos);
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _cargando = false;
      });
    }
  }

  List<Piloto> get _pilotosFiltrados {
    final consulta = _textoBusqueda.toLowerCase().trim();
    if (consulta.isEmpty) return _pilotos;

    return _pilotos.where((piloto) {
      return piloto.nombreCompleto.toLowerCase().contains(consulta) ||
          piloto.teamName.toLowerCase().contains(consulta) ||
          piloto.driverNumber.toString().contains(consulta);
    }).toList();
  }

  Future<void> _abrirDetalle(Piloto piloto) async {
    final nuevaValoracion = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (context) => DetallePilotoScreen(piloto: piloto),
      ),
    );

    if (nuevaValoracion != null && mounted) {
      setState(() => piloto.valoracion = nuevaValoracion);
    }
  }

  Future<void> _anadirPiloto() async {
    final nuevoPiloto = await Navigator.push<Piloto>(
      context,
      MaterialPageRoute(builder: (context) => const AltaPilotoScreen()),
    );

    if (nuevoPiloto == null || !mounted) return;

    final existe = _pilotos.any(
      (piloto) => piloto.driverNumber == nuevoPiloto.driverNumber,
    );
    if (existe) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ya existe un piloto con ese dorsal.')),
      );
      return;
    }

    setState(() => _pilotos.add(nuevoPiloto));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${nuevoPiloto.nombreCompleto} se ha añadido.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pilotos = _pilotosFiltrados;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.flag_rounded, color: Color(0xFFE10600), size: 25),
            SizedBox(width: 9),
            Text(
              'F1 GRID',
              style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _anadirPiloto,
            tooltip: 'Añadir piloto',
            icon: const Icon(Icons.add_circle_outline, size: 27),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cabecera(),
              const SizedBox(height: 17),
              TextField(
                controller: _buscador,
                onChanged: (valor) => setState(() => _textoBusqueda = valor),
                decoration: InputDecoration(
                  hintText: 'Buscar piloto, escuderia o dorsal...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _textoBusqueda.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _buscador.clear();
                            setState(() => _textoBusqueda = '');
                          },
                          icon: const Icon(Icons.close),
                        ),
                ),
              ),
              const SizedBox(height: 19),
              Row(
                children: [
                  const Text(
                    'PARRILLA',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _cargando ? 'CARGANDO...' : '${pilotos.length} PILOTOS',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              Expanded(child: _contenido(pilotos)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _anadirPiloto,
        backgroundColor: const Color(0xFFE10600),
        foregroundColor: Colors.white,
        tooltip: 'Añadir piloto',
        child: const Icon(Icons.person_add_alt_1),
      ),
    );
  }

  Widget _cabecera() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFFE10600), Color(0xFF76100F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FORMULA 1',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.1,
              fontSize: 11,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'PILOTOS',
            style: TextStyle(
              fontSize: 29,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Datos de la ultima sesion disponible',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _contenido(List<Piloto> pilotos) {
    if (_cargando) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFE10600)),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: Colors.white54),
              const SizedBox(height: 12),
              const Text(
                'No se han podido cargar los pilotos',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              const SizedBox(height: 7),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
              const SizedBox(height: 17),
              FilledButton.icon(
                onPressed: _cargarPilotos,
                icon: const Icon(Icons.refresh),
                label: const Text('Volver a intentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (pilotos.isEmpty) {
      return const Center(
        child: Text(
          'No hay pilotos que coincidan con la busqueda.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60),
        ),
      );
    }

    return ListView.separated(
      itemCount: pilotos.length,
      padding: const EdgeInsets.only(bottom: 90),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final piloto = pilotos[index];
        return _tarjetaPiloto(piloto);
      },
    );
  }

  Widget _tarjetaPiloto(Piloto piloto) {
    final numeroColor = _colorEquipo(piloto.teamColour);

    return Material(
      color: const Color(0xFF1B1D24),
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        borderRadius: BorderRadius.circular(17),
        onTap: () => _abrirDetalle(piloto),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFF2C2E37)),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 39,
                child: Text(
                  piloto.driverNumber.toString().padLeft(2, '0'),
                  style: TextStyle(
                    color: numeroColor,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              FotoPiloto(piloto: piloto, radio: 27),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      piloto.nombreCompleto,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      piloto.teamName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFFFC857), size: 13),
                        const SizedBox(width: 3),
                        Text(
                          '${piloto.valoracion.toStringAsFixed(0)}/10',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white38),
            ],
          ),
        ),
      ),
    );
  }
}

Color _colorEquipo(String hex) {
  try {
    return Color(int.parse('FF${hex.replaceAll('#', '')}', radix: 16));
  } catch (_) {
    return const Color(0xFFE10600);
  }
}
