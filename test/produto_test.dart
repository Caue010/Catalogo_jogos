import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catalogo_produtos/produto.dart';

Produto criarProduto(String nome) => Produto(
      nome: nome,
      descricao: 'Jogo de teste',
      preco: 10.0,
      quantidade: 1,
      icone: Icons.gamepad,
    );

void main() {
  test('recusa nome vazio', () {
    expect(() => criarProduto(''), throwsArgumentError);
  });

  test('recusa nome formado somente por espacos', () {
    expect(() => criarProduto('   '), throwsArgumentError);
  });

  test('aceita nome valido', () {
    expect(criarProduto('Minecraft').nome, 'Minecraft');
  });
}
