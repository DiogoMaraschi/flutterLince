import 'package:app_fechamentos/model/model.dart';

class Lote implements Model {
  final int? id;
  final int numeroLote;
  final int referenciaId;
  final int quantidade;

  Lote({
    this.id,
    required this.numeroLote,
    required this.referenciaId,
    required this.quantidade,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'numero_lote': numeroLote,
      'referencia_id': referenciaId,
      'quantidade': quantidade,
    };
  }

  factory Lote.fromMap(Map<String, dynamic> map) {
    return Lote(
      id: map['id'],
      numeroLote: map['numero_lote'],
      referenciaId: map['referencia_id'],
      quantidade: map['quantidade'],
    );
  }
}
