import 'package:app_fechamentos/database/database_helper.dart';
import 'package:app_fechamentos/model/referencia.dart';
import 'package:app_fechamentos/repository/repository.dart';

class ReferenciasRepository implements Repository<Referencia> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  static const String tableName = 'referencias';

  @override
  Future<void> atualizar(Referencia referencia) async {
    await databaseHelper.atualizar(
      tableName,
      referencia.toMap(),
      referencia.id!,
    );
  }

  @override
  Future<List<Referencia>> buscar() async {
    final resultado = await databaseHelper.buscar(tableName);

    return resultado.map((map) => Referencia.fromMap(map)).toList();
  }

  @override
  Future<void> deletar(int id) async {
    await databaseHelper.deletar(tableName, id);
  }

  @override
  Future<int> salvar(Referencia referencia) async {
    return await databaseHelper.inserir(tableName, referencia.toMap());
  }
}
