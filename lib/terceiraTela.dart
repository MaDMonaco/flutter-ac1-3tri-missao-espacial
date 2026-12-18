import 'package:flutter/material.dart';
import 'widgets.dart';
import 'quartaTela.dart';

class TerceiraTela extends StatefulWidget {
  final String comandante;
  final int tripulantes;
  final double distancia;
  final int dias;
  final double custoCombustivel;
  final double custoOxigenio;
  final double orcamentoTotal;

  const TerceiraTela({
    super.key,
    required this.comandante,
    required this.tripulantes,
    required this.distancia,
    required this.dias,
    required this.custoCombustivel,
    required this.custoOxigenio,
    required this.orcamentoTotal,
  });

  @override
  State<TerceiraTela> createState() => _TerceiraTelaState();
}

class _TerceiraTelaState extends State<TerceiraTela> {
  final orcamentoDisponivelController = TextEditingController();
  final percentualVelocidadeController = TextEditingController();
  String erro = "Atenção! É necessário preencher todas as informações para prosseguir.";
  double saldoExibido = 0;
  bool calculado = false;
  double orcamentoDisponivel = 0;
  double saldoFinal = 0;
  double percetualVelocidade = 0;
  double fatorDesgaste = 0;
  bool probabilidadePane = false;

  
                     

  void mostrarAlert(String mensagem,  orcamentoDisponivel, saldoFinal, percetualVelocidade, fatorDesgaste, probabilidadePane, {bool falencia = false}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Resultados'),
          content: Column(
            children: [
              Text(
              mensagem,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: saldoExibido < 0 ? Colors.red : Colors.black,
                ),
              ),
              if (falencia) 
              Text(
                  "Risco Crítico de Falência Financeira",
                  style: TextStyle(color: Colors.red),
                ),
            ]
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuartaTela(
                      comandante: widget.comandante,
                      tripulantes: widget.tripulantes,
                      distancia: widget.distancia,
                      dias: widget.dias,
                      custoCombustivel: widget.custoCombustivel,
                      custoOxigenio: widget.custoOxigenio,
                      orcamentoTotal: widget.orcamentoTotal,
                      orcamentoDisponivel: orcamentoDisponivel,
                      saldoFinal: saldoFinal,
                      percentualVelocidade: percetualVelocidade,
                      fatorDesgaste: fatorDesgaste,
                      probabilidadePane: probabilidadePane,
                    ),
                  ),
                );
              },
              child: const Text('ok'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('cancelar'),
            )
          ],
        );
      },
    );
  }

  void avancar() {
    final orcamentoDisponivel =
        double.tryParse(orcamentoDisponivelController.text) ?? 0;
    final percetualVelocidade =
        double.tryParse(percentualVelocidadeController.text) ?? 0;

    if (orcamentoDisponivel > 0 &&
        percetualVelocidade >= 1 &&
        percetualVelocidade <= 100) {
      double saldoFinal = orcamentoDisponivel - widget.orcamentoTotal;

      setState(() {
        if (percetualVelocidade > 80) {
          probabilidadePane = true;
        }
        fatorDesgaste = (percetualVelocidade / 10) * widget.dias;
        saldoExibido = saldoFinal;
        calculado = true;
      });

      if (calculado){
        mostrarAlert("Saldo Final: \$ ${saldoExibido.toStringAsFixed(2)}", orcamentoDisponivel, saldoFinal, percetualVelocidade, fatorDesgaste, probabilidadePane);
      }
      if (calculado && saldoExibido < 0){
        mostrarAlert("Saldo Final: \$ ${saldoExibido.toStringAsFixed(2)}\n", orcamentoDisponivel, saldoFinal, percetualVelocidade, fatorDesgaste, probabilidadePane, falencia: true);
      }
    } else {
      if (orcamentoDisponivel <= 0) {
        setState(() {
          erro += "\n O orçamento disponível deve ser superior à 0";
        });
      }
      if (percetualVelocidade < 1 || percetualVelocidade > 100) {
        setState(() {
          erro += "\n O percentual de velocidade deve ser entre 1 e 100";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestão de Risco e Ajuste de Motores")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              texto(
                orcamentoDisponivelController,
                "Orçamento Disponível em Caixa (Verba do Governo)",
                TextInputType.number,
              ),
              SizedBox(height: 10),
              texto(
                percentualVelocidadeController,
                "Percentual de Velocidade dos Motores",
                TextInputType.number,
              ),
              SizedBox(height: 20),
              botao(avancar, "Avançar para O Relatório Final da Missão"),
              SizedBox(height: 30),
              Text(erro),
            ],
          ),
        ),
      ),
    );
  }
}
