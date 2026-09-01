import 'package:app_fechamentos/database/database_helper.dart';
import 'package:app_fechamentos/model/lote.dart';
import 'package:app_fechamentos/repository/repository.dart';

class LoteRepository implements Repository<Lote> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  static const String tableName = 'lotes';
  @override
  Future<void> atualizar(Lote lote) async {
    await databaseHelper.atualizar(tableName, lote.toMap(), lote.id!);
  }

  @override
  Future<List<Lote>> buscar() async {
    final resultado = await databaseHelper.buscar(tableName);

    return resultado.map((map) => Lote.fromMap(map)).toList();
  }

  @override
  Future<void> deletar(int id) async {
    await databaseHelper.deletar(tableName, id);
  }

  @override
  Future<int> salvar(Lote lote) async {
    return await databaseHelper.inserir(tableName, lote.toMap());
  }
}
