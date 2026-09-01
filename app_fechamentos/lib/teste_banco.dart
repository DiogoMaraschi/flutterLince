import 'package:app_fechamentos/model/fornecedor.dart';
import 'package:app_fechamentos/model/servico.dart';
import 'package:app_fechamentos/model/referencia.dart';
import 'package:app_fechamentos/model/lote.dart';
import 'package:app_fechamentos/model/servico_lote.dart';

import 'package:app_fechamentos/repository/fornecedor_repository.dart';
import 'package:app_fechamentos/repository/referencia_repository.dart';
import 'package:app_fechamentos/repository/servico_repository.dart';
import 'package:app_fechamentos/repository/lote_repository.dart';
import 'package:app_fechamentos/repository/servico_lote_repository.dart';

class TesteBanco {
  Future<void> executar() async {
    final fornecedorRepository = FornecedorRepository();
    final servicoRepository = ServicoRepository();
    final referenciaRepository = ReferenciasRepository();
    final loteRepository = LoteRepository();
    final servicoLoteRepository = ServicoLoteRepository();

    // 1. FORNECEDOR
    final fornecedor = Fornecedor(nome: 'Fornecedor Teste');

    final fornecedorId = await fornecedorRepository.salvar(fornecedor);

    print('Fornecedor criado: $fornecedorId');

    // 2. SERVIÇO
    final servico = Servico(nome: 'Costura');

    final servicoId = await servicoRepository.salvar(servico);

    print('Serviço criado: $servicoId');

    // 3. REFERÊNCIA
    final referencia = Referencia(
      codigo: 'POLO001',
      descricao: 'Polo masculina teste',
    );

    final referenciaId = await referenciaRepository.salvar(referencia);

    print('Referência criada: $referenciaId');

    // 4. LOTE
    final lote = Lote(
      numeroLote: 100,
      referenciaId: referenciaId,
      quantidade: 500,
    );

    final loteId = await loteRepository.salvar(lote);

    print('Lote criado: $loteId');

    // 5. SERVIÇO DO LOTE
    final servicoLote = ServicoLote(
      loteId: loteId,
      fornecedorId: fornecedorId,
      servicoId: servicoId,
      quantidade: 500,
      valorUnitario: 0.80,
      data: DateTime.now().toIso8601String(),
    );

    final servicoLoteId = await servicoLoteRepository.salvar(servicoLote);

    print('Serviço do lote criado: $servicoLoteId');

    // 6. BUSCAR RELATÓRIO
    final relatorio = await servicoLoteRepository.buscarPorLote(100);

    print('\n========== RELATÓRIO ==========');

    for (final item in relatorio) {
      print('Lote: ${item.numeroLote}');
      print('Referência: ${item.codigoReferencia}');
      print('Serviço: ${item.servico}');
      print('Fornecedor: ${item.fornecedor}');
      print('Quantidade: ${item.quantidade}');
      print('Valor unitário: ${item.valorUnitario}');
      print('Data: ${item.data}');
      print('-------------------------------');
    }
  }
}
