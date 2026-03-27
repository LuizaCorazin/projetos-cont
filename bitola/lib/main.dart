import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final TextEditingController distanciaController = TextEditingController();
  final TextEditingController correnteController = TextEditingController();

  double bitola110 = 0;
  double bitola220 = 0;

  void calcular(BuildContext context) {
    double distancia = double.tryParse(distanciaController.text) ?? 0;
    double corrente = double.tryParse(correnteController.text) ?? 0;

    // ✅ fórmulas da atividade
    double calc110 = (2 * corrente * distancia) / 294.64;
    double calc220 = (2 * corrente * distancia) / 510.4;

    setState(() {
      bitola110 = calc110;
      bitola220 = calc220;
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Resultado"),
        content: Text(
          "Bitola para 127V: ${bitola110.toStringAsFixed(2)} mm²\n"
          "Bitola para 220V: ${bitola220.toStringAsFixed(2)} mm²",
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
                  "Calculadora de bitola (mm²)",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                campo("Distância (m)", distanciaController),
                const SizedBox(height: 10),

                campo("Corrente (A)", correnteController),

                const SizedBox(height: 20),

                Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: () {
                      calcular(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text("Calcular"),
                  ),
                ),

                const SizedBox(height: 20),

                Text("Bitola 127V: ${bitola110.toStringAsFixed(2)} mm²"),
                Text("Bitola 220V: ${bitola220.toStringAsFixed(2)} mm²"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
