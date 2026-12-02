import 'package:flutter/material.dart';

import 'screens/lista_pilotos_screen.dart';

void main() {
  runApp(const F1PilotosApp());
}

class F1PilotosApp extends StatelessWidget {
  const F1PilotosApp({super.key});

  @override
  Widget build(BuildContext context) {
    const colorPrincipal = Color(0xFFE10600);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'F1 Pilotos',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101116),
        colorScheme: ColorScheme.fromSeed(
          seedColor: colorPrincipal,
          brightness: Brightness.dark,
          primary: colorPrincipal,
          surface: const Color(0xFF1B1D24),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101116),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF20222A),
          labelStyle: const TextStyle(color: Colors.white70),
          hintStyle: const TextStyle(color: Colors.white38),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF343640)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: colorPrincipal, width: 1.5),
          ),
        ),
      ),
      home: const ListaPilotosScreen(),
    );
  }
}
