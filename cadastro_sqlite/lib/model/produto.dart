class Produto {
  Produto({
    this.id,
    required this.nome,
    required this.preco,
    required this.quantidade,
  });

  final int? id;
  final String nome;
  final double preco;
  final int quantidade;

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nome': nome,
      'preco': preco,
      'quantidade': quantidade,
    };
  }

  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id: map['id'] as int?,
      nome: map['nome'] as String,
      preco: (map['preco'] as num).toDouble(),
      quantidade: map['quantidade'] as int,
    );
  }
}
