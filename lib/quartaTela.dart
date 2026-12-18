import 'package:flutter/material.dart';
import 'widgets.dart';
import 'main.dart';

class QuartaTela extends StatelessWidget {
  final String comandante;
  final int tripulantes;
  final double distancia;
  final int dias;
  final double custoCombustivel;
  final double custoOxigenio;
  final double orcamentoTotal;
  final double orcamentoDisponivel;
  final double saldoFinal;
  final double percentualVelocidade;
  final double fatorDesgaste;
  final bool probabilidadePane;

  const QuartaTela({
    super.key,
    required this.comandante,
    required this.tripulantes,
    required this.distancia,
    required this.dias,
    required this.custoCombustivel,
    required this.custoOxigenio,
    required this.orcamentoTotal,
    required this.orcamentoDisponivel,
    required this.saldoFinal,
    required this.percentualVelocidade,
    required this.fatorDesgaste,
    required this.probabilidadePane,
  });

  @override
  Widget build(BuildContext context) {
    final String status = (saldoFinal >= 0 && percentualVelocidade <= 80)
        ? "Missão Concluída com Sucesso"
        : "Missão Resgatada com Avarias";

    void reiniciar() {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Tela()),
        (route) => false,
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("O Relatório Final da Missão")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              titulo("Comandante $comandante"),
              linha("Tripulantes", "$tripulantes", Colors.black),

              titulo("Rota"),
              linha(
                "Distância",
                "${distancia.toStringAsFixed(2)} anos-luz",
                Colors.black,
              ),
              linha("Dias estimados", "$dias", Colors.black),

              titulo("Discriminação Financeira"),
              linha(
                "Custo do Combustível",
                "\$ ${custoCombustivel.toStringAsFixed(2)}",
                Colors.black,
              ),
              linha(
                "Custo do Oxigênio",
                "\$ ${custoOxigenio.toStringAsFixed(2)}",
                Colors.black,
              ),
              linha(
                "Orçamento Total Necessário",
                "\$ ${orcamentoTotal.toStringAsFixed(2)}",
                Colors.black,
              ),

              titulo("Caixa"),
              linha(
                "Orçamento Disponível",
                "\$ ${orcamentoDisponivel.toStringAsFixed(2)}",
                Colors.black,
              ),
              linha(
                "Saldo Final",
                "\$ ${saldoFinal.toStringAsFixed(2)}",
                saldoFinal < 0 ? Colors.red : Colors.green,
              ),
              if (saldoFinal < 0)
                Text(
                  "Risco Crítico de Falência Financeira",
                  style: TextStyle(color: Colors.red),
                ),

              titulo("Motores"),
              linha(
                "Percentual de Velocidade",
                "${percentualVelocidade.toStringAsFixed(2)} %",
                Colors.black,
              ),
              linha(
                "Fator de Desgaste",
                fatorDesgaste.toStringAsFixed(2),
                Colors.black,
              ),
              if (probabilidadePane)
                Text(
                  "Alerta: Alta Probabilidade de Pane",
                  style: TextStyle(color: Colors.orange),
                ),
              
              titulo("Status Final"),
              Text(
                status,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: saldoFinal >= 0 && percentualVelocidade <= 80 ? Colors.green : Colors.red,
                ),
              ),
              SizedBox(height: 20),
              botao(reiniciar, "Reiniciar Missão"),
            ],
          ),
        ),
      ),
    );
  }
}
