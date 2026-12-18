import 'package:flutter/material.dart';
import 'widgets.dart';
import 'segundaTela.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const 
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Tela()
    );
  }
}

class Tela extends StatefulWidget {
  const Tela({super.key});

  @override
  State<Tela> createState() => _Telastate();
}

class _Telastate extends State<Tela> {
  final comandanteController = TextEditingController();
  final tripulantesController = TextEditingController();
  final distanciaController = TextEditingController();
  String erro =
      "Atenção! É necessário preencher todas as informações para prosseguir.";

  void avancar() {
    final String comandante = (comandanteController.text);
    final int tripulantes = int.tryParse(tripulantesController.text) ?? 0;
    final double distancia = double.tryParse(distanciaController.text) ?? 0;
    if (comandante != "" && tripulantes > 0 && distancia > 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SegundaTela(
            comandante: comandante,
            tripulantes: tripulantes,
            distancia: distancia,
          ),
        ),
      );
    } else {
      if (comandante == "") {
        setState(() {
          erro += "\n Comandante não pode ser nulo";
        });
      }
      if (tripulantes <= 0) {
        setState(() {
          erro += "\n O número de tripulantes deve ser superior à 0";
        });
      }
      if (distancia <= 0) {
        setState(() {
          erro += "\n A distãncia deve ser superior à 0";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Configuração Inicial da Tripulação e Destino"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              texto(
                comandanteController,
                "Nome do comandante",
                TextInputType.text,
              ),
              SizedBox(height: 10),
              texto(
                tripulantesController,
                "Quantidade de Tripulantes",
                TextInputType.number,
              ),
              SizedBox(height: 10),
              texto(
                distanciaController,
                "Distância do Destino em Anos-Luz",
                TextInputType.number,
              ),
              SizedBox(height: 20),
              botao(avancar, "Avançar para Recursos"),
              SizedBox(height: 30),
              Text(erro),
            ],
          ),
        ),
      ),
    );
  }
}
