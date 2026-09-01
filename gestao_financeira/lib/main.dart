import 'package:flutter/material.dart';
import 'api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final api = ApiService();

  await api.buscarDespesas();

  runApp(
    const MaterialApp(
      home: Scaffold(body: Center(child: Text('Teste API APEX'))),
    ),
  );
}
