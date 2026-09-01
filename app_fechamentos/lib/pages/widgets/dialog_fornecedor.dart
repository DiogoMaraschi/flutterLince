import 'package:app_fechamentos/model/fornecedor.dart';
import 'package:app_fechamentos/repository/fornecedor_repository.dart';
import 'package:flutter/material.dart';

class DialogFornecedor extends StatefulWidget {
  const DialogFornecedor({super.key, this.fornecedor});

  final Fornecedor? fornecedor;

  @override
  State<DialogFornecedor> createState() => _DialogFornecedorState();
}

class _DialogFornecedorState extends State<DialogFornecedor> {
  final TextEditingController _controller = TextEditingController();

  final FornecedorRepository fornecedorRepository = FornecedorRepository();

  @override
  void initState() {
    super.initState();

    if (widget.fornecedor != null) {
      _controller.text = widget.fornecedor!.nome;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.fornecedor == null ? 'Novo fornecedor' : 'Editar fornecedor',
      ),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(
          labelText: 'Nome',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: salvar,
          child: Text(widget.fornecedor == null ? 'Salvar' : 'Atualizar'),
        ),
      ],
    );
  }

  Future<void> salvar() async {
    //TODO
  }
}
