import 'package:assincrono/main.dart';
import 'package:assincrono/model/pessoa.dart';
import 'package:assincrono/model/tipo_sanguineo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TelaFormulario extends StatefulWidget {
  const TelaFormulario({super.key, this.pessoa});

  final Pessoa? pessoa;

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final formKey = GlobalKey<FormState>();

  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final telefoneController = TextEditingController();
  final githubController = TextEditingController();

  TipoSanguineo tipoSelecionado = TipoSanguineo.aPositivo;

  @override
  void initState() {
    super.initState();

    if (widget.pessoa != null) {
      nomeController.text = widget.pessoa!.nome;
      emailController.text = widget.pessoa!.email;
      telefoneController.text = widget.pessoa!.telefone;
      githubController.text = widget.pessoa!.github;
      tipoSelecionado = widget.pessoa!.tipoSanguineo;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.pessoa == null ? 'Cadastrar pessoa' : 'Editar pessoa',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Digite o nome';
                  }
                  return null;
                },
                controller: nomeController,
                decoration: const InputDecoration(labelText: 'Nome completo'),
              ),
              TextFormField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Digite o e-mail';
                  }
                  if (!value.contains('@')) {
                    return 'Digite um e-mail valido';
                  }
                  return null;
                },
                controller: emailController,
                decoration: const InputDecoration(labelText: 'E-mail'),
              ),
              TextFormField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Digite o telefone';
                  }
                  return null;
                },
                controller: telefoneController,
                decoration: const InputDecoration(labelText: 'Telefone'),
              ),
              TextFormField(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Digite o github';
                  }
                  return null;
                },
                controller: githubController,
                decoration: const InputDecoration(labelText: 'Link do GitHub'),
              ),
              DropdownButtonFormField<TipoSanguineo>(
                initialValue: tipoSelecionado,
                decoration: const InputDecoration(labelText: 'Tipo sanguíneo'),
                items: TipoSanguineo.values.map((tipo) {
                  return DropdownMenuItem(
                    value: tipo,
                    child: Text(nomeTipoSanguineo(tipo)),
                  );
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    tipoSelecionado = valor!;
                  });
                },
              ),
              ElevatedButton(
                onPressed: () {
                  final pessoaNova = Pessoa(
                    nome: nomeController.text,
                    email: emailController.text,
                    telefone: telefoneController.text,
                    github: githubController.text,
                    tipoSanguineo: tipoSelecionado,
                  );
                  final provider = Provider.of<EstadoListaDePessoas>(
                    context,
                    listen: false,
                  );

                  if (widget.pessoa == null) {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    provider.incluir(pessoaNova);
                  } else {
                    final index = provider.pessoas.indexOf(widget.pessoa!);

                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    provider.alterar(index, pessoaNova);
                  }

                  Navigator.pop(context);
                },
                child: Text(
                  widget.pessoa == null ? 'Cadastrar' : 'Salvar alterações',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
