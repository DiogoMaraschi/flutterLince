import 'package:app_fechamentos/model/model.dart';

class ServicoLote implements Model {
  final int? id;
  final int loteId;
  final int fornecedorId;
  final int servicoId;
  final int quantidade;
  final double valorUnitario;
  final String data;

  ServicoLote({
    this.id,
    required this.loteId,
    required this.fornecedorId,
    required this.servicoId,
    required this.quantidade,
    required this.valorUnitario,
    required this.data,
  });

  @override
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'lote_id': loteId,
      'fornecedor_id': fornecedorId,
      'servico_id': servicoId,
      'quantidade': quantidade,
      'valor_unitario': valorUnitario,
      'data': data,
    };
  }

  factory ServicoLote.fromMap(Map<String, dynamic> map) {
    return ServicoLote(
      id: map['id'],
      loteId: map['lote_id'],
      fornecedorId: map['fornecedor_id'],
      servicoId: map['servico_id'],
      quantidade: map['quantidade'],
      valorUnitario: map['valor_unitario'],
      data: map['data'],
    );
  }
}
