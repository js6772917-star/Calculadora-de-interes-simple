import 'package:flutter/material.dart';
import 'resultado_vista.dart';

class CalculadoraVista extends StatefulWidget {
  const CalculadoraVista({super.key});

  @override
  State<CalculadoraVista> createState() => _CalculadoraVistaState();
}

class _CalculadoraVistaState extends State<CalculadoraVista> {
  final pController = TextEditingController();
  final rController = TextEditingController();
  final tController = TextEditingController();

  void calcular() {
    double? p = double.tryParse(pController.text);
    double? r = double.tryParse(rController.text);
    double? t = double.tryParse(tController.text);

    if (p == null || r == null || t == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Llena todos los campos con números')),
      );
      return;
      
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultadoVista(p: p, r: r, t: t),
      ),
    );
  }

  void limpiar() {
    pController.clear();
    rController.clear();
    tController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'I = (P × R × T) / 100',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: pController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'P (Principal)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: rController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'R (Porcentaje %)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: tController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'T (Tiempo)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: calcular,
                    child: const Text('Calcular'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: limpiar,
                    child: const Text('Limpiar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
