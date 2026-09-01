import 'package:app_fechamentos/database/database_helper.dart';
import 'package:app_fechamentos/model/fornecedor.dart';
import 'package:app_fechamentos/repository/repository.dart';

class FornecedorRepository implements Repository<Fornecedor> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  static const String tableName = 'fornecedores';

  @override
  Future<int> salvar(Fornecedor fornecedor) async {
    return await databaseHelper.inserir(tableName, fornecedor.toMap());
  }

  @override
  Future<List<Fornecedor>> buscar() async {
    final resultado = await databaseHelper.buscarAtivos(tableName);

    return resultado.map((map) => Fornecedor.fromMap(map)).toList();
  }

  @override
  Future<void> deletar(int id) async {
    await databaseHelper.atualizar(tableName, {'ativo': 0}, id);
  }

  @override
  Future<void> atualizar(Fornecedor fornecedor) async {
    await databaseHelper.atualizar(
      tableName,
      fornecedor.toMap(),
      fornecedor.id!,
    );
  }
}
