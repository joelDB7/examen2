import 'package:flutter/material.dart';

class PaginaPerfil extends StatelessWidget {
  const PaginaPerfil({super.key});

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
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    "Mi Perfil",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 300,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Nombre: Joel Delgado",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            const SizedBox(height: 15),
            Container(
              width: 250,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Text(
                    "Medicamentos",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Divider(),
                  Text("Ibuprofeno"),
                  Text("Quetorolaco"),
                  Text("Mexapin"),
                ],
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(250, 45),
              ),
              onPressed: () => Navigator.pushNamed(context, '/alarmas'),
              child: const Text(
                "Tono de alarmas",
                style: TextStyle(color: Colors.black),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(250, 45),
              ),
              onPressed: () => Navigator.pushNamed(context, '/historial'),
              child: const Text(
                "Ver historial de tomas",
                style: TextStyle(color: Colors.black),
              ),
            ),
            const Spacer(),
            barraInferiorCustom(context),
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
