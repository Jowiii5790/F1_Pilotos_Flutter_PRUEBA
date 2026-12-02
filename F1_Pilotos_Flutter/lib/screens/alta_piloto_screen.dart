import 'package:flutter/material.dart';

import '../models/piloto.dart';

class AltaPilotoScreen extends StatefulWidget {
  const AltaPilotoScreen({super.key});

  @override
  State<AltaPilotoScreen> createState() => _AltaPilotoScreenState();
}

class _AltaPilotoScreenState extends State<AltaPilotoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _numeroController = TextEditingController();
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _equipoController = TextEditingController();
  final _fotoController = TextEditingController();

  @override
  void dispose() {
    _numeroController.dispose();
    _nombreController.dispose();
    _apellidoController.dispose();
    _equipoController.dispose();
    _fotoController.dispose();
    super.dispose();
  }

  void _guardarPiloto() {
    if (!_formKey.currentState!.validate()) return;

    final piloto = Piloto.creadoManualmente(
      numero: int.parse(_numeroController.text.trim()),
      nombre: _nombreController.text.trim(),
      apellido: _apellidoController.text.trim(),
      equipo: _equipoController.text.trim(),
      foto: _fotoController.text.trim(),
    );

    Navigator.pop(context, piloto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ANADIR PILOTO')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NUEVO PILOTO',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Completa los datos para incorporarlo a tu parrilla.',
                  style: TextStyle(color: Colors.white54),
                ),
                const SizedBox(height: 23),
                _campo(
                  controller: _numeroController,
                  etiqueta: 'Dorsal',
                  icono: Icons.tag,
                  teclado: TextInputType.number,
                  validador: (valor) {
                    final numero = int.tryParse(valor ?? '');
                    if (numero == null || numero < 1 || numero > 99) {
                      return 'Introduce un dorsal entre 1 y 99';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                _campo(
                  controller: _nombreController,
                  etiqueta: 'Nombre',
                  icono: Icons.person_outline,
                ),
                const SizedBox(height: 14),
                _campo(
                  controller: _apellidoController,
                  etiqueta: 'Apellido',
                  icono: Icons.badge_outlined,
                ),
                const SizedBox(height: 14),
                _campo(
                  controller: _equipoController,
                  etiqueta: 'Escuderia',
                  icono: Icons.flag_outlined,
                ),
                const SizedBox(height: 14),
                _campo(
                  controller: _fotoController,
                  etiqueta: 'URL de la foto (opcional)',
                  icono: Icons.image_outlined,
                  teclado: TextInputType.url,
                  obligatorio: false,
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _guardarPiloto,
                    icon: const Icon(Icons.person_add_alt_1),
                    label: const Text('ANADIR A LA LISTA'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFE10600),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'El piloto añadido manualmente solo se conserva mientras la aplicacion esta abierta.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _campo({
    required TextEditingController controller,
    required String etiqueta,
    required IconData icono,
    TextInputType teclado = TextInputType.text,
    bool obligatorio = true,
    String? Function(String?)? validador,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: teclado,
      decoration: InputDecoration(
        labelText: etiqueta,
        prefixIcon: Icon(icono),
      ),
      validator: validador ??
          (valor) {
            if (obligatorio && (valor == null || valor.trim().isEmpty)) {
              return 'Este campo es obligatorio';
            }
            return null;
          },
    );
  }
}
