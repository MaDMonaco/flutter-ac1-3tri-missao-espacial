import 'terceiraTela.dart';
import 'package:flutter/material.dart';
import 'widgets.dart';

class SegundaTela extends StatefulWidget {
  final String comandante;
  final int tripulantes;
  final double distancia;

  const SegundaTela({
    super.key,
    required this.comandante,
    required this.tripulantes,
    required this.distancia,
  });

  @override
  State<SegundaTela> createState() => _SegundaTelaState();
}

class _SegundaTelaState extends State<SegundaTela> {
  final diasController = TextEditingController();
  final custoKGcombustivelController = TextEditingController();
  String erro =
      "Atenção! É necessário preencher todas as informações para prosseguir.";

  void avancar() {
    final dias = int.tryParse(diasController.text) ?? 0;
    final custoKGcobustivel = (double.tryParse(custoKGcombustivelController.text) ?? 0);

    if (dias > 0 && custoKGcobustivel > 0) {
      //Combustível Total (kg) = (Distância * Tripulantes) * 1000
      double combustivelTotal = (widget.distancia * widget.tripulantes) * 1000;

      //Custo do Combustível ($) = Combustível Total * Custo por quilo
      double custoCombustivel = combustivelTotal * custoKGcobustivel;

      //Ração de Oxigênio (kg) = Tripulantes * Dias * 2.5
      double racaoOxigenio = widget.tripulantes * dias * 2.5;

      //Custo do Oxigênio ($) = Ração de Oxigênio * 50
      double custoOxigenio = racaoOxigenio * 50;

      //Orçamento Total Necessário ($) = Custo do Combustível + Custo do Oxigênio
      double orcamentoTotal = custoCombustivel + custoOxigenio;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TerceiraTela(
            comandante: widget.comandante,
            tripulantes: widget.tripulantes,
            distancia: widget.distancia,
            dias: dias,
            custoCombustivel: custoCombustivel,
            custoOxigenio: custoOxigenio,
            orcamentoTotal: orcamentoTotal,
          ),
        ),
      );
    } else {
      if (dias <= 0) {
        setState(() {
          erro += "\n O número de dias deve ser superior à 0";
        });
      }
      if (custoKGcobustivel <= 0) {
        setState(() {
          erro += "\n O custo por quilo de combustível deve ser superior à 0";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cálculo de Recursos e Suprimentos")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              texto(
                diasController,
                "Dias estimados para a viagem",
                TextInputType.number,
              ),
              SizedBox(height: 10),
              texto(
                custoKGcombustivelController,
                "Custo por quilo de combustível espacial em dólares",
                TextInputType.number,
              ),
              SizedBox(height: 20),
              botao(
                avancar,
                "Avançar para Gestão de Risco e Ajuste de Motores",
              ),
              SizedBox(height: 30),
              Text(erro),
            ],
          ),
        ),
      ),
    );
  }
}
