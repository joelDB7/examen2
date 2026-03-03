import 'package:flutter/material.dart';

class PaginaAlarmas extends StatefulWidget {
  const PaginaAlarmas({super.key});

  @override
  State<PaginaAlarmas> createState() => _PaginaAlarmasState();
}

class _PaginaAlarmasState extends State<PaginaAlarmas> {
  double _nivelVolumen = 0.5;
  String _tonoSeleccionado = "Boom boom";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            tituloSuperior(),
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Tono de alarma",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                color: const Color(0xFF90CAF9),
                child: Stack(
                  children: [
                    ListView(
                      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                      children: [
                        _opcionTono("Bing bang"),
                        _opcionTono("Boom boom"),
                        _opcionTono("Tilin tilin"),
                        _opcionTono("Yum yum"),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                          ),
                          onPressed: () =>
                              Navigator.pushNamed(context, '/historial'),
                          child: const Text("Avanzar a Historial"),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 10,
                      right: 15,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          color: Colors.yellow,
                          child: const Text(
                            "Guardar",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.volume_mute, color: Color(0xFF0D47A1)),
                      Expanded(
                        child: Slider(
                          value: _nivelVolumen,
                          onChanged: (v) => setState(() => _nivelVolumen = v),
                          activeColor: Colors.brown,
                          inactiveColor: const Color(0xFFD7CCC8),
                        ),
                      ),
                      const Icon(Icons.volume_up, color: Color(0xFF0D47A1)),
                    ],
                  ),
                  Text(
                    "${(_nivelVolumen * 100).toInt()}%",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ],
              ),
            ),
            barraInferiorCustom(context),
          ],
        ),
      ),
    );
  }

  Widget _opcionTono(String nombre) {
    bool esSeleccionado = _tonoSeleccionado == nombre;
    return GestureDetector(
      onTap: () => setState(() => _tonoSeleccionado = nombre),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF0D47A1)),
        ),
        child: Row(
          children: [
            Text(
              nombre,
              style: TextStyle(
                fontWeight: esSeleccionado
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            const Spacer(),
            const Icon(Icons.play_circle_fill, color: Colors.blue),
            if (esSeleccionado) const Icon(Icons.check, color: Colors.green),
          ],
        ),
      ),
    );
  }
}

// --- TÍTULO SUPERIOR ---
Widget tituloSuperior() {
  return Container(
    width: double.infinity,
    color: const Color(0xFF0D47A1),
    padding: const EdgeInsets.symmetric(vertical: 10),
    alignment: Alignment.center,
    child: const Text(
      "Joel Delgado 6j",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

// --- BARRA INFERIOR ---
Widget barraInferiorCustom(BuildContext context) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Divider(color: Colors.black, thickness: 8, height: 8),
      Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Icon(Icons.medication_rounded, size: 30, color: Colors.black),
            const Icon(Icons.hourglass_empty, size: 30, color: Colors.black),
            const Icon(Icons.access_time, size: 30, color: Colors.black),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: const Icon(Icons.person, size: 25, color: Colors.black),
            ),
          ],
        ),
      ),
    ],
  );
}
