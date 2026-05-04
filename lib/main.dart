import 'package:flutter/material.dart';

void main() => runApp(CalculadorMedia());

class CalculadorMedia extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculador de Média',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const TelaMedia(),
    );
  }
}

class TelaMedia extends StatefulWidget {
  const TelaMedia({super.key});

  @override
  State<TelaMedia> createState() => _TelaMediaState();
}

class _TelaMediaState extends State<TelaMedia> {

  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final nota1Controller = TextEditingController();
  final nota2Controller = TextEditingController();
  final nota3Controller = TextEditingController();

  String resultado = "";

  void calcularMedia() {
    double n1 = double.tryParse(nota1Controller.text) ?? 0;
    double n2 = double.tryParse(nota2Controller.text) ?? 0;
    double n3 = double.tryParse(nota3Controller.text) ?? 0;

    double media = (n1 + n2 + n3) / 3;

    setState(() {
      resultado =
      "Resultado:\n"
          "Nome: ${nomeController.text}\n"
          "eMail: ${emailController.text}\n"
          "Notas: $n1 - $n2 - $n3\n"
          "Média: ${media.toStringAsFixed(2)}";
    });
  }

  void limparCampos() {
    nomeController.clear();
    emailController.clear();
    nota1Controller.clear();
    nota2Controller.clear();
    nota3Controller.clear();

    setState(() {
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tarefa Final - DPM 1"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "CALCULADOR DE MÉDIA",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                hintText: "NOME",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: "eMAIL",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nota1Controller,
                    decoration: const InputDecoration(
                      hintText: "Nota 1",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: nota2Controller,
                    decoration: const InputDecoration(
                      hintText: "Nota 2",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: nota3Controller,
                    decoration: const InputDecoration(
                      hintText: "Nota 3",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 45,
              child: ElevatedButton(

                onPressed: calcularMedia,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                ),
                child: const Text("CALCULA MÉDIA"),
              ),
            ),

            const SizedBox(height: 20),

            Text(resultado),

            const SizedBox(height: 20),

            SizedBox(
              height: 45,
              child: ElevatedButton(
                onPressed: limparCampos,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                ),
                child: const Text("APAGA OS CAMPOS"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}