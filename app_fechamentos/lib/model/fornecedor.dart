import 'package:app_fechamentos/model/model.dart';

class Fornecedor implements Model {
  final int? id;
  final String nome;
  final bool ativo;

  Fornecedor({this.id, required this.nome, this.ativo = true});

  @override
  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': id, 'nome': nome, 'ativo': ativo ? 1 : 0};
  }

  factory Fornecedor.fromMap(Map<String, dynamic> map) {
    return Fornecedor(
      id: map['id'],
      nome: map['nome'],
      ativo: map['ativo'] == 1,
    );
  }
}
