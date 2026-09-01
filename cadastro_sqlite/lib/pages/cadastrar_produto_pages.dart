import 'package:cadastro_sqlite/model/produto.dart';
import 'package:cadastro_sqlite/state/state_lista_produtos.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CadastrarProdutoPages extends StatefulWidget {
  const CadastrarProdutoPages({super.key, this.produto});

  final Produto? produto;

  @override
  State<CadastrarProdutoPages> createState() => _CadastrarProdutoPagesState();
}

class _CadastrarProdutoPagesState extends State<CadastrarProdutoPages> {
  final nomeController = TextEditingController();
  final precoController = TextEditingController();
  final quantidadeController = TextEditingController();
  String textBotao = 'Salvar';

  @override
  void initState() {
    super.initState();
    if (widget.produto != null) {
      nomeController.text = widget.produto!.nome;
      precoController.text = widget.produto!.preco.toString();
      quantidadeController.text = widget.produto!.quantidade.toString();
      textBotao = 'Atualizar';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastrar Produto')),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(labelText: 'Nome'),
            controller: nomeController,
          ),

          TextField(
            decoration: InputDecoration(labelText: 'Preço'),
            controller: precoController,
          ),

          TextField(
            decoration: InputDecoration(labelText: 'Quantidade'),
            controller: quantidadeController,
          ),
          ElevatedButton(
            onPressed: () async {
              final nome = nomeController.text;
              final double preco = double.parse(precoController.text);
              final qtd = int.parse(quantidadeController.text);

              final produto = Produto(
                id: widget.produto?.id,
                nome: nome,
                preco: preco,
                quantidade: qtd,
              );

              if (widget.produto == null) {
                await context.read<EstadoListaProdutos>().inserirProduto(
                  produto,
                );
              } else {
                await context.read<EstadoListaProdutos>().atualizarProduto(
                  produto,
                );
              }

              Navigator.pop(context);
            },
            child: Text(textBotao),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    precoController.dispose();
    quantidadeController.dispose();

    super.dispose();
  }
}
