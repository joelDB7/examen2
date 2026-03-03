import 'package:flutter/material.dart';

class PaginaHistorial extends StatefulWidget {
  const PaginaHistorial({super.key});

  @override
  State<PaginaHistorial> createState() => _PaginaHistorialState();
}

class _PaginaHistorialState extends State<PaginaHistorial> {
  String _seccionActiva = "Hoy";

  // Listas de datos para reutilizar
  final List<Widget> tomasHoy = [
    _itemSimple("Ibuprofeno", "10:10 am", true),
    _itemSimple("Quetorolaco", "8:30 pm", true),
    _itemSimple("Mexapin", "5:20 am", false),
    _itemSimple("Ibuprofeno", "11:00 pm", true),
    _itemSimple("Quetorolaco", "7:30 pm", false),
    _itemSimple("Mexapin", "6:40 am", false),
    _itemSimple("Ibuprofeno", "9:50 pm", true),
    _itemSimple("Mexapin", "12:00 pm", false),
  ];

  final List<Widget> tomasSemana = [
    _itemSimple("Mexapin", "Lunes - 08:00 am", true),
    _itemSimple("Quetorolaco", "Martes - 10:00 pm", true),
    _itemSimple("Ibuprofeno", "Miércoles - 07:00 am", true),
    _itemSimple("Mexapin", "Jueves - 09:00 pm", false),
    _itemSimple("Quetorolaco", "Viernes - 11:00 am", true),
    _itemSimple("Ibuprofeno", "Sábado - 06:00 pm", true),
    _itemSimple("Mexapin", "Domingo - 12:00 pm", true),
    _itemSimple("Ibuprofeno", "Lunes - 11:00 pm", false),
    _itemSimple("Quetorolaco", "Martes - 05:00 am", true),
    _itemSimple("Mexapin", "Miércoles - 03:00 pm", true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF90CAF9),
      body: SafeArea(
        child: Column(
          children: [
            tituloSuperior(),
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(10),
              child: const Text(
                "Historial de tomas",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(
                    colors: [Colors.black, Colors.blue],
                  ),
                ),
                child: Row(
                  children: [
                    _botonFiltro("Hoy"),
                    _botonFiltro("Semana"),
                    _botonFiltro("Todo"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    color: Colors.yellow,
                    child: const Text(
                      "Regresar",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                children: _generarLista(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botonFiltro(String titulo) {
    bool activa = _seccionActiva == titulo;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _seccionActiva = titulo),
        child: Container(
          decoration: BoxDecoration(
            color: activa ? Colors.white24 : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _generarLista() {
    if (_seccionActiva == "Hoy") return tomasHoy;
    if (_seccionActiva == "Semana") return tomasSemana;
    // TODO = HOY + SEMANA
    return [...tomasHoy, ...tomasSemana];
  }

  static Widget _itemSimple(String n, String h, bool t) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(n, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(h),
            ],
          ),
          Text(
            t ? "✓ Tomada" : "✗ No Tomada",
            style: TextStyle(
              color: t ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
