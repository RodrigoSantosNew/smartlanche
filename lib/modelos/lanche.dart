// criando a clsse  Lanchee
class Lanche {
  String id;
  String nome;
  String descricao;
  double preco;
  String imagemUrl;
  int quantidade; // quantidade para o carrinho
  // aqui estou utilizando o construtor  para pedir  id nome descrição preço
  Lanche({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.imagemUrl,
    this.quantidade = 0, //  começa com 0 o carrinho  vazio
  });
}
