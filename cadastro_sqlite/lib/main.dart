import 'package:cadastro_sqlite/database/database_helper.dart';
import 'package:cadastro_sqlite/pages/produtos_pages.dart';
import 'package:cadastro_sqlite/repository/produto_repositoryImpl.dart';
import 'package:cadastro_sqlite/state/state_lista_produtos.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) =>
          EstadoListaProdutos(ProdutoRepositoryImpl(DatabaseHelper())),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: ProdutosPages(),
    );
  }
}
