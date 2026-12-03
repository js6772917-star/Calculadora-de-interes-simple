import 'package:flutter/material.dart';

class ResultadoVista extends StatelessWidget {
  final double p;
  final double r;
  final double t;

  const ResultadoVista({
    super.key,
    required this.p,
    required this.r,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    double i = (p * r * t) / 100;
    double total = p + i;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'I = (P × R × T) / 100',
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'I = ($p × $r × $t) / 100',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const Divider(height: 30),
                    Text(
                      'Interés: \$${i.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Total (P + I): \$${total.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Calcular otro'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
