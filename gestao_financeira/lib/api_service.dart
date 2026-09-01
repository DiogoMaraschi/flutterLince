import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://oracleapex.com/ords/projeto_integrador';

  // CLIENT_ID
  final String clientId = 'p2TCRP7PjaxXP_yucYaesQ..';

  // CLIENT_SECRET
  final String clientSecret = '_hShInWFtqaoTgeemrEA5g..';

  Future<String?> obterToken() async {
    final url = Uri.parse('$baseUrl/oauth/token');
    try {
      final credenciais = base64Encode(utf8.encode('$clientId:$clientSecret'));

      print('CLIENT_ID: $clientId');

      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Basic $credenciais',
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: {'grant_type': 'client_credentials'},
      );

      print('TOKEN STATUS: ${response.statusCode}');
      print('TOKEN RESPONSE: ${response.body}');
      print('========================================');

      if (response.statusCode == 200) {
        final dados = jsonDecode(response.body);

        final token = dados['access_token'];

        if (token != null) {
          print('TOKEN OBTIDO COM SUCESSO!');
          return token;
        }

        print('ERRO: access_token não encontrado.');
        return null;
      }

      print('ERRO AO OBTER TOKEN.');

      return null;
    } catch (e) {
      print('ERRO DE CONEXÃO AO OBTER TOKEN: $e');

      return null;
    }
  }

  // ============================================================
  // 2. BUSCA AS DESPESAS
  // ============================================================

  Future<void> buscarDespesas() async {
    print('');
    print('########################################');
    print('INICIANDO BUSCA DE DESPESAS');
    print('########################################');

    final token = await obterToken();

    if (token == null) {
      print('Não foi possível obter o token.');
      return;
    }

    final url = Uri.parse('$baseUrl/financeiro/despesas');

    print('========================================');
    print('CONSUMINDO API');
    print('URL: $url');
    print('========================================');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print('API STATUS: ${response.statusCode}');
      print('API RESPONSE: ${response.body}');
      print('========================================');

      if (response.statusCode == 200) {
        print('API FUNCIONOU!');

        final dados = jsonDecode(response.body);

        print('DADOS RECEBIDOS:');
        print(dados);
      } else {
        print('ERRO AO CONSUMIR A API.');
      }
    } catch (e) {
      print('ERRO DE CONEXÃO COM A API: $e');
    }
  }
}
