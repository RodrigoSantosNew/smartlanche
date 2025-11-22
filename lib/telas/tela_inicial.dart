import 'package:flutter/material.dart';
import '../componentes/card_lanche.dart';
import '../dados/dados_lanches.dart';
import '../modelos/lanche.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  List<Lanche> carrinho = [];

  void _adicionarAoCarrinho(Lanche lanche) {
    setState(() {
      // Verifica se o lanche já está no carrinho
      final lancheNoCarrinho = carrinho.firstWhere(
        (item) => item.id == lanche.id,
        orElse: () =>
            Lanche(id: '', nome: '', descricao: '', preco: 0, imagemUrl: ''),
      );

      if (lancheNoCarrinho.id.isNotEmpty) {
        // Se já está, aumenta a quantidade
        lancheNoCarrinho.quantidade++;
      } else {
        // Se não está, adiciona com quantidade 1
        carrinho.add(
          Lanche(
            id: lanche.id,
            nome: lanche.nome,
            descricao: lanche.descricao,
            preco: lanche.preco,
            imagemUrl: lanche.imagemUrl,
            quantidade: 1,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${lanche.nome} adicionado! (Total: ${_getQuantidadeLanche(lanche.id)})',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Função para pegar a quantidade de um lanche
  int _getQuantidadeLanche(String lancheId) {
    final lancheNoCarrinho = carrinho.firstWhere(
      (item) => item.id == lancheId,
      orElse: () =>
          Lanche(id: '', nome: '', descricao: '', preco: 0, imagemUrl: ''),
    );
    return lancheNoCarrinho.id.isNotEmpty ? lancheNoCarrinho.quantidade : 0;
  }

  // Função para calcular o total de itens (todas as quantidades somadas)
  int _getTotalItens() {
    return carrinho.fold(0, (total, lanche) => total + lanche.quantidade);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🍔 SmartLanche'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Carrinho: ${_getTotalItens()} itens'),
                          SizedBox(height: 4),
                          // Mostra cada lanche com sua quantidade
                          for (var lanche in carrinho)
                            if (lanche.quantidade > 0)
                              Text('• ${lanche.nome}: ${lanche.quantidade}'),
                        ],
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );
                },
              ),
              if (_getTotalItens() > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      _getTotalItens().toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        children: [
          for (var lanche in lanches)
            CardLanche(
              lanche: lanche,
              aoClicar: () {
                _adicionarAoCarrinho(lanche);
              },
            ),
        ],
      ),
    );
  }
}
