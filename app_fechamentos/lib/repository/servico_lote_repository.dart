import 'package:app_fechamentos/database/database_helper.dart';
import 'package:app_fechamentos/model/servico_lote.dart';
import 'package:app_fechamentos/model/servico_lote_relatorio.dart';
import 'package:app_fechamentos/repository/repository.dart';

class ServicoLoteRepository implements Repository<ServicoLote> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  static const String tableName = 'servicos_lote';

  @override
  Future<void> atualizar(ServicoLote servicoLote) async {
    await databaseHelper.atualizar(
      tableName,
      servicoLote.toMap(),
      servicoLote.id!,
    );
  }

  @override
  Future<List<ServicoLote>> buscar() async {
    final resultado = await databaseHelper.buscar(tableName);

    return resultado.map((map) => ServicoLote.fromMap(map)).toList();
  }

  @override
  Future<void> deletar(int id) async {
    await databaseHelper.deletar(tableName, id);
  }

  @override
  Future<int> salvar(ServicoLote servicoLote) async {
    return await databaseHelper.inserir(tableName, servicoLote.toMap());
  }

  Future<List<ServicoLoteRelatorio>> buscarPorLote(int numeroLote) async {
    final resultado = await databaseHelper.buscarServicosPorLote(numeroLote);

    return resultado.map((map) => ServicoLoteRelatorio.fromMap(map)).toList();
  }
}
