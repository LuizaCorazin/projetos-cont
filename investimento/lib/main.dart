import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final TextEditingController valorController = TextEditingController();
  final TextEditingController mesesController = TextEditingController();
  final TextEditingController jurosController = TextEditingController();

  double totalSemJuros = 0;
  double totalComJuros = 0;

  void calcular(BuildContext context) {
    double valorMensal = double.tryParse(valorController.text) ?? 0;
    int meses = int.tryParse(mesesController.text) ?? 0;
    double juros = (double.tryParse(jurosController.text) ?? 0) / 100;

    // ✅ sem juros
    double semJuros = valorMensal * meses;

    // ✅ com juros (CORRIGIDO)
    double comJuros = 0;

    for (int i = 0; i < meses; i++) {
      comJuros = comJuros * (1 + juros) + valorMensal;
    }

    setState(() {
      totalSemJuros = semJuros;
      totalComJuros = comJuros;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Resultado"),
        content: Text(
          "Total sem juros: R\$ ${totalSemJuros.toStringAsFixed(2)}\n"
          "Total com juros: R\$ ${totalComJuros.toStringAsFixed(2)}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Widget campo(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF1E2A38),
        body: Center(
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Simulador de Investimentos",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                campo("Investimento mensal", valorController),
                const SizedBox(height: 10),

                campo("Número de meses", mesesController),
                const SizedBox(height: 10),

                campo("Taxa de juros (%)", jurosController),

                const SizedBox(height: 20),

                Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: () {
                      calcular(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text("Simular"),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "Total sem juros: R\$ ${totalSemJuros.toStringAsFixed(2)}",
                ),
                Text(
                  "Total com juros: R\$ ${totalComJuros.toStringAsFixed(2)}",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
