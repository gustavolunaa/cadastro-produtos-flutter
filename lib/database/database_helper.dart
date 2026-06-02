import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/produto.dart';

class DatabaseHelper {
  static const String keyProdutos = 'produtos';

  static Future<void> insertProduto(Produto produto) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> produtos =
        prefs.getStringList(keyProdutos) ?? [];

    produtos.add(
      jsonEncode({
        'nome': produto.nome,
        'preco': produto.preco,
      }),
    );

    await prefs.setStringList(
      keyProdutos,
      produtos,
    );
  }

  static Future<List<Produto>> getProdutos() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> produtos =
        prefs.getStringList(keyProdutos) ?? [];

    return produtos.map((item) {
      final map = jsonDecode(item);

      return Produto(
        nome: map['nome'],
        preco: map['preco'],
      );
    }).toList();
  }
}