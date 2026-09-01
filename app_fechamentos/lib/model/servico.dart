import 'package:app_fechamentos/model/model.dart';

class Servico implements Model {
  final int? id;
  final String nome;

  Servico({this.id, required this.nome});

  @override
  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': id, 'nome': nome};
  }

  factory Servico.fromMap(Map<String, dynamic> map) {
    return Servico(id: map['id'], nome: map['nome']);
  }
}
