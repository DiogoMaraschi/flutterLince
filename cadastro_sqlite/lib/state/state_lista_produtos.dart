import 'package:cadastro_sqlite/repository/produto_repositoryImpl.dart';
import 'package:flutter/material.dart';
import '../model/produto.dart';

class EstadoListaProdutos with ChangeNotifier {
  final ProdutoRepositoryImpl repository;

  EstadoListaProdutos(this.repository) {
    carregarProdutos();
  }

  final List<Produto> _produtos = [];

  List<Produto> get produtos => List.unmodifiable(_produtos);

  Future<void> carregarProdutos() async {
    final lista = await repository.buscarProdutos();
    _produtos.clear();
    _produtos.addAll(lista);

    notifyListeners();
  }

  Future<void> inserirProduto(Produto produto) async {
    await repository.inserirProduto(produto);
    await carregarProdutos();
  }

  Future<void> atualizarProduto(Produto produto) async {
    await repository.atualizarProduto(produto);
    await carregarProdutos();
  }

  Future<void> excluirProduto(int id) async {
    await repository.excluirProduto(id);
    await carregarProdutos();
  }
}
