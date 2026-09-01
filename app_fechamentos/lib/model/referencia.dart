import 'package:app_fechamentos/model/model.dart';

class Referencia implements Model {
  final int? id;
  final String codigo;
  final String descricao;

  Referencia({this.id, required this.codigo, required this.descricao});

  @override
  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': id, 'codigo': codigo, 'descricao': descricao};
  }

  factory Referencia.fromMap(Map<String, dynamic> map) {
    return Referencia(
      id: map['id'],
      codigo: map['codigo'],
      descricao: map['descricao'],
    );
  }
}
