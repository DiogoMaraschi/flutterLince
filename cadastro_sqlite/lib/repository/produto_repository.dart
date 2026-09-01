import 'package:cadastro_sqlite/model/produto.dart';

abstract class ProdutoRepository {
  Future<int> inserirProduto(Produto produto);

  Future<List<Produto>> buscarProdutos();

  Future<int> atualizarProduto(Produto produto);

  Future<int> excluirProduto(int id);
}
