import 'package:flutter/material.dart';
import '../modelos/lanche.dart';

class CardLanche extends StatelessWidget {
  final Lanche lanche;
  final Function aoClicar;

  const CardLanche({super.key, required this.lanche, required this.aoClicar});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(
          lanche.imagemUrl,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
        title: Text(lanche.nome),
        subtitle: Text(lanche.descricao),
        trailing: Text("R\$${lanche.preco}"),
        onTap: () => aoClicar(),
      ),
    );
  }
}
