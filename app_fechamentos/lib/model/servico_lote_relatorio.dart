class ServicoLoteRelatorio {
  final int numeroLote;
  final String codigoReferencia;
  final String servico;
  final String fornecedor;
  final int quantidade;
  final double valorUnitario;
  final String data;

  ServicoLoteRelatorio({
    required this.numeroLote,
    required this.codigoReferencia,
    required this.servico,
    required this.fornecedor,
    required this.quantidade,
    required this.valorUnitario,
    required this.data,
  });

  factory ServicoLoteRelatorio.fromMap(Map<String, dynamic> map) {
    return ServicoLoteRelatorio(
      numeroLote: map['numero_lote'],
      codigoReferencia: map['referencia_codigo'],
      servico: map['servico_nome'],
      fornecedor: map['fornecedor_nome'],
      quantidade: map['quantidade'],
      valorUnitario: map['valor_unitario'],
      data: map['data'],
    );
  }
}
