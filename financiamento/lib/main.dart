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
  final TextEditingController jurosController = TextEditingController();
  final TextEditingController parcelasController = TextEditingController();
  final TextEditingController taxasController = TextEditingController();

  double total = 0;
  double parcela = 0;

  void calcular(BuildContext context) {
    double valor = double.tryParse(valorController.text) ?? 0;
    double juros = (double.tryParse(jurosController.text) ?? 0) / 100;
    int parcelas = int.tryParse(parcelasController.text) ?? 1;
    double taxas = double.tryParse(taxasController.text) ?? 0;

    // ✅ taxas entram no financiamento
    double valorFinanciado = valor + taxas;

    double parcelaCalc;

    if (juros > 0) {
      parcelaCalc =
          (valorFinanciado * juros) / (1 - (1 / pow(1 + juros, parcelas)));
    } else {
      parcelaCalc = valorFinanciado / parcelas;
    }

    double totalCalc = parcelaCalc * parcelas;

    setState(() {
      parcela = parcelaCalc;
      total = totalCalc;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Resultado"),
        content: Text(
          "Valor total: R\$ ${total.toStringAsFixed(2)}\n"
          "Valor da parcela: R\$ ${parcela.toStringAsFixed(2)}",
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
                  "Simulador de Financiamento",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                campo("Valor do financiamento", valorController),
                const SizedBox(height: 10),

                campo("Taxa de juros (%)", jurosController),
                const SizedBox(height: 10),

                campo("Número de parcelas", parcelasController),
                const SizedBox(height: 10),

                campo("Taxas adicionais", taxasController),

                const SizedBox(height: 20),

                Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: () {
                      calcular(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text("Calcular"),
                  ),
                ),

                const SizedBox(height: 20),

                Text("Valor total: R\$ ${total.toStringAsFixed(2)}"),
                Text("Parcela: R\$ ${parcela.toStringAsFixed(2)}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
