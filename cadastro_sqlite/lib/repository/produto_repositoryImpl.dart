import 'package:cadastro_sqlite/repository/produto_repository.dart';

import '../database/database_helper.dart';
import '../model/produto.dart';

class ProdutoRepositoryImpl implements ProdutoRepository {
  final DatabaseHelper databaseHelper;

  ProdutoRepositoryImpl(this.databaseHelper);

  @override
  Future<int> inserirProduto(Produto produto) {
    return databaseHelper.inserirProduto(produto);
  }

  @override
  Future<List<Produto>> buscarProdutos() {
    return databaseHelper.buscarProdutos();
  }

  @override
  Future<int> atualizarProduto(Produto produto) {
    return databaseHelper.atualizarProduto(produto);
  }

  @override
  Future<int> excluirProduto(int id) {
    return databaseHelper.excluirProduto(id);
  }
}
