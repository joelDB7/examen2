import 'package:flutter/material.dart';
import 'package:myapp/pantallas/historial%20de%20tomas.dart';
import 'package:myapp/pantallas/mi%20perfil.dart';
import 'package:myapp/pantallas/tono%20de%20alarma.dart';

void main() {
  runApp(const MiAppSalud());
}

class MiAppSalud extends StatelessWidget {
  const MiAppSalud({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PaginaPerfil(),
        '/alarmas': (context) => const PaginaAlarmas(),
        '/historial': (context) => const PaginaHistorial(),
      },
    );
  }
}
