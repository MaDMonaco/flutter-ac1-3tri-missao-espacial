import 'package:flutter/material.dart';

Widget texto(TextEditingController controller, String texto, TextInputType tipo) {
  return TextField(
    controller: controller,
    keyboardType: tipo,
    decoration: InputDecoration(labelText: texto),
  );
}

Widget botao(VoidCallback funcao, String texto) {
  return ElevatedButton(
    onPressed: funcao, 
    child: Text(texto)
  );
}

Widget linha(String rotulo, String valor, Color cor) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(rotulo,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 10),
        Text(
          valor,
          style: TextStyle(color: cor),
        ),
      ],
    ),
  );
}

Widget titulo(String texto) {
  return Padding(
    padding: EdgeInsets.all(4),
    child: Text(
      texto,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );
}
