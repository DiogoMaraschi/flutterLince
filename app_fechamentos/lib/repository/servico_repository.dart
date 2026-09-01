import 'package:app_fechamentos/database/database_helper.dart';
import 'package:app_fechamentos/model/servico.dart';
import 'package:app_fechamentos/repository/repository.dart';

class ServicoRepository implements Repository<Servico> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  static const String tableName = 'servicos';

  @override
  Future<void> atualizar(Servico servico) async {
    await databaseHelper.atualizar(tableName, servico.toMap(), servico.id!);
  }

  @override
  Future<List<Servico>> buscar() async {
    final resultado = await databaseHelper.buscar(tableName);

    return resultado.map((map) => Servico.fromMap(map)).toList();
  }

  @override
  Future<void> deletar(int id) async {
    await databaseHelper.deletar(tableName, id);
  }

  @override
  Future<int> salvar(Servico servico) async {
    return await databaseHelper.inserir(tableName, servico.toMap());
  }
}
