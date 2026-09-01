import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const String databaseName = 'confeccao.db';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await openDatabase(
      databaseName,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE fornecedores (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT NOT NULL,
          ativo INTEGER NOT NULL DEFAULT 1
          )
        ''');

        await db.execute('''
          CREATE TABLE servicos (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE referencias (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          codigo TEXT NOT NULL,
          descricao TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE lotes (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          numero_lote INTEGER NOT NULL,
          referencia_id INTEGER NOT NULL,
          quantidade INTEGER NOT NULL,
          FOREIGN KEY (referencia_id) REFERENCES referencias(id)
          )
        ''');

        await db.execute('''
          CREATE TABLE servicos_lote (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          lote_id INTEGER NOT NULL,
          fornecedor_id INTEGER NOT NULL,
          servico_id INTEGER NOT NULL,
          quantidade INTEGER NOT NULL,
          valor_unitario REAL NOT NULL,
          data TEXT NOT NULL,

          FOREIGN KEY (lote_id) REFERENCES lotes(id),
          FOREIGN KEY (fornecedor_id) REFERENCES fornecedores(id),
          FOREIGN KEY (servico_id) REFERENCES servicos(id)
          )
        ''');
      },
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
    return _database!;
  }

  Future<int> inserir(String tabela, Map<String, dynamic> dados) async {
    final db = await database;

    return await db.insert(tabela, dados);
  }

  Future<List<Map<String, dynamic>>> buscar(String tabela) async {
    final db = await database;
    return await db.query(tabela);
  }

  Future<int> deletar(String tabela, int id) async {
    final db = await database;
    return db.delete(tabela, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> atualizar(
    String tabela,
    Map<String, dynamic> dados,
    int id,
  ) async {
    final db = await database;
    return db.update(tabela, dados, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> buscarServicosPorLote(
    int numeroLote,
  ) async {
    final db = await database;

    return await db.rawQuery(
      '''
    SELECT
      l.numero_lote,
      r.codigo AS referencia_codigo,
      s.nome AS servico_nome,
      f.nome AS fornecedor_nome,
      sl.quantidade,
      sl.valor_unitario,
      sl.data
    FROM servicos_lote sl
    JOIN lotes l
      ON l.id = sl.lote_id
    JOIN referencias r
      ON r.id = l.referencia_id
    JOIN servicos s
      ON s.id = sl.servico_id
    JOIN fornecedores f
      ON f.id = sl.fornecedor_id
    WHERE l.numero_lote = ?
    ''',
      [numeroLote],
    );
  }

  Future<List<Map<String, dynamic>>> buscarAtivos(String tabela) async {
    final db = await database;

    return await db.query(tabela, where: 'ativo = ?', whereArgs: [1]);
  }

  Future<void> apagarBanco() async {
    final caminho = await getDatabasesPath();
    await deleteDatabase('$caminho/$databaseName');

    _database = null;
  }
}
