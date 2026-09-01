import 'package:cadastro_sqlite/model/produto.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const String nomeBanco = 'cadastro.db';
  static const String nomeTabela = 'produtos';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await openDatabase(
      nomeBanco,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
      CREATE TABLE $nomeTabela (
      id INTEGER PRIMARY KEY  AUTOINCREMENT,
      nome TEXT NOT NULL,
      preco REAL NOT NULL,
      quantidade INTEGER NOT NULL
      )
''');
      },
    );

    return _database!;
  }

  Future<int> inserirProduto(Produto produto) async {
    final db = await database;

    return db.insert(nomeTabela, produto.toMap());
  }

  Future<List<Produto>> buscarProdutos() async {
    final db = await database;

    final maps = await db.query(nomeTabela);

    return maps.map((map) {
      return Produto.fromMap(map);
    }).toList();
  }

  Future<int> atualizarProduto(Produto produto) async {
    final db = await database;

    return db.update(
      nomeTabela,
      produto.toMap(),
      where: 'id = ?',
      whereArgs: [produto.id],
    );
  }

  Future<int> excluirProduto(int id) async {
    final db = await database;

    return db.delete(nomeTabela, where: 'id = ?', whereArgs: [id]);
  }
}
