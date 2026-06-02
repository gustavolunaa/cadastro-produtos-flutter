import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/produto.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final nomeController = TextEditingController();
  final precoController = TextEditingController();

  List<Produto> produtos = [];

  @override
  void initState() {
    super.initState();
    carregarProdutos();
  }

  Future<void> carregarProdutos() async {
    produtos = await DatabaseHelper.getProdutos();
    setState(() {});
  }

  Future<void> salvarProduto() async {
    if (nomeController.text.isEmpty || precoController.text.isEmpty) {
      return;
    }

    await DatabaseHelper.insertProduto(
      Produto(
        nome: nomeController.text,
        preco: double.parse(precoController.text),
      ),
    );

    nomeController.clear();
    precoController.clear();

    carregarProdutos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Produtos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome do Produto'),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: precoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Preço'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: salvarProduto,
              child: const Text('Salvar'),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: produtos.length,
                itemBuilder: (context, index) {
                  final produto = produtos[index];

                  return Card(
                    child: ListTile(
                      title: Text(produto.nome),
                      subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
