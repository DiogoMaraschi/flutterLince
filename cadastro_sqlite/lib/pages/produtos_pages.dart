import 'package:cadastro_sqlite/pages/cadastrar_produto_pages.dart';
import 'package:cadastro_sqlite/state/state_lista_produtos.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProdutosPages extends StatelessWidget {
  const ProdutosPages({super.key});

  Future<bool?> confirmarExclusao(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir produto'),
          content: const Text('Tem certeza que deseja excluir este produto?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancelar'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produtos')),

      body: Consumer<EstadoListaProdutos>(
        builder: (context, estado, child) {
          return ListView.builder(
            itemCount: estado.produtos.length,

            itemBuilder: (context, index) {
              final produto = estado.produtos[index];

              return ListTile(
                title: Text(produto.nome),
                subtitle: Text('R\$ ${produto.preco}'),

                trailing: IconButton(
                  onPressed: () async {
                    if (await confirmarExclusao(context) == true) {
                      await context.read<EstadoListaProdutos>().excluirProduto(
                        produto.id!,
                      );
                    }
                  },
                  icon: const Icon(Icons.delete),
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CadastrarProdutoPages(produto: produto),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('botao clicado');
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CadastrarProdutoPages()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
