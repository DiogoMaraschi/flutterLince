import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  final chaveFormulario = GlobalKey<FormState>();

  final nomeController = TextEditingController();
  final idadeController = TextEditingController();

  String nomeSalvo = '';
  int idadeSalva = 0;
  bool inativo = false;
  bool inativoSalvo = false;

  void salvar() {
    if (chaveFormulario.currentState!.validate()) {
      setState(() {
        nomeSalvo = nomeController.text;
        idadeSalva = int.parse(idadeController.text);
        inativoSalvo = inativo;
      });
    }
  }

  String? validarNome(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'O nome não pode ser vazio';
    }

    if (valor.length < 3) {
      return 'O nome precisa ter pelo menos 3 letras';
    }

    if (valor[0] != valor[0].toUpperCase()) {
      return 'O nome precisa começar com letra maiúscula';
    }

    return null;
  }

  String? validarIdade(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'A idade não pode ser vazia';
    }

    final idade = int.tryParse(valor);

    if (idade == null) {
      return 'A idade precisa ser um número válido';
    }

    if (idade < 18) {
      return 'A idade precisa ser maior ou igual a 18';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Formulário')),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Form(
                key: chaveFormulario,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nomeController,
                      decoration: InputDecoration(labelText: 'Nome'),
                      validator: validarNome,
                    ),

                    TextFormField(
                      controller: idadeController,
                      decoration: InputDecoration(labelText: 'Idade'),
                      keyboardType: TextInputType.number,
                      validator: validarIdade,
                    ),

                    CheckboxListTile(
                      title: Text('Inativo'),
                      value: inativo,
                      onChanged: (valor) {
                        setState(() {
                          inativo = valor ?? false;
                        });
                      },
                    ),

                    ElevatedButton(onPressed: salvar, child: Text('Salvar')),
                  ],
                ),
              ),

              SizedBox(height: 20),

              if (nomeSalvo.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  color: inativoSalvo ? Colors.grey : Colors.green,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nome: $nomeSalvo'),
                      Text('Idade: $idadeSalva'),
                      Text('Status: ${inativoSalvo ? 'Inativo' : 'Ativo'}'),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
