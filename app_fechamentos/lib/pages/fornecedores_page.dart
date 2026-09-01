import 'package:app_fechamentos/model/fornecedor.dart';
import 'package:app_fechamentos/pages/widgets/dialog_fornecedor.dart';
import 'package:app_fechamentos/repository/fornecedor_repository.dart';
import 'package:flutter/material.dart';

class FornecedoresPage extends StatefulWidget {
  const FornecedoresPage({super.key});

  @override
  State<FornecedoresPage> createState() => _CadastroFornecedoresState();
}

class _CadastroFornecedoresState extends State<FornecedoresPage> {
  final TextEditingController _controller = TextEditingController();
  final FornecedorRepository fornecedorRepository = FornecedorRepository();
  List<Fornecedor> fornecedores = [];

  @override
  void initState() {
    super.initState();
    carregarFornecedores();
  }

  Future<void> carregarFornecedores() async {
    final resultado = await fornecedorRepository.buscar();

    setState(() {
      fornecedores = resultado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Fornecedores')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: fornecedores.length,
              itemBuilder: (context, index) {
                final fornecedor = fornecedores[index];

                return ListTile(
                  title: Text(fornecedor.nome),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () async {
                          await fornecedorRepository.deletar(fornecedor.id!);
                          await carregarFornecedores();
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () async {
                          final alterou = await showDialog(
                            context: context,
                            builder: (context) {
                              return DialogFornecedor(fornecedor: fornecedor);
                            },
                          );
                          if (alterou == true) {
                            carregarFornecedores();
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return const DialogFornecedor();
                },
              );
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
