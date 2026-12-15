import 'dart:io';
import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';

void main() async {
  var sistema = GerenciadorFinanceiro();
  bool rodando = true;

  print('=== MEU GERENCIADOR FINANCEIRO ===');
  print('Bem-vindo! Organize suas receitas e despesas.\n');

  while (rodando) {
    print('\n--- MENU ---');
    print('1 - Cadastrar Receita');
    print('2 - Cadastrar Despesa');
    print('3 - Listar Movimentações');
    print('4 - Filtrar Movimentações');
    print('5 - Remover por ID');
    print('6 - Resumo Financeiro');
    print('0 - Sair');
    stdout.write('Opção: ');
    String? opcao = stdin.readLineSync();

    if (opcao == '1' || opcao == '2') {
      String tipo = (opcao == '1') ? 'Receita' : 'Despesa';
      cadastrar(sistema, tipo);
    } else if (opcao == '3') {
      listar(sistema.lista);
    } else if (opcao == '4') {
      filtrar(sistema);
    } else if (opcao == '5') {
      remover(sistema);
    } else if (opcao == '6') {
      await sistema.mostrarResumo();
    } else if (opcao == '0') {
      print('Saindo... Até logo!');
      rodando = false;
    } else {
      print('Opção inválida!');
    }
  }
}

void cadastrar(GerenciadorFinanceiro sistema, String tipo) {
  stdout.write('Descrição: ');
  String desc = stdin.readLineSync()?.trim() ?? '';
  if (desc.isEmpty) {
    print('Erro: A descrição não pode ficar vazia.');
    return;
  }

  stdout.write('Valor: ');
  String valorTexto = stdin.readLineSync()?.replaceAll(',', '.') ?? '';
  double valor;
  try {
    valor = double.parse(valorTexto);
    if (!valor.isFinite || valor <= 0) {
      print('Erro: Digite um valor positivo.');
      return;
    }
  } catch (e) {
    print('Erro: Digite apenas números válidos.');
    return;
  }

  stdout.write('Categoria: ');
  String cat = stdin.readLineSync()?.trim() ?? '';
  if (cat.isEmpty) {
    print('Erro: A categoria não pode ficar vazia.');
    return;
  }

  sistema.cadastrar(desc, valor, tipo, cat);
  print('$tipo cadastrada com sucesso!');
}

void listar(List<Movimentacao> lista) {
  print('\n--- LISTA ---');
  if (lista.isEmpty) {
    print('Nenhum registro encontrado.');
    return;
  }
  for (var item in lista) {
    print('[${item.id}] ${item.tipo} | ${item.descricao} | ${item.categoria} | R\$ ${item.valor.toStringAsFixed(2)}');
  }
}

void filtrar(GerenciadorFinanceiro sistema) {
  print('\nFiltrar por: 1 - Tipo | 2 - Categoria');
  stdout.write('Escolha: ');
  String? escolha = stdin.readLineSync();

  if (escolha == '1') {
    print('1 - Receita | 2 - Despesa');
    stdout.write('Tipo: ');
    String? t = stdin.readLineSync();
    if (t == '1') listar(sistema.filtrarPorTipo('Receita'));
    else if (t == '2') listar(sistema.filtrarPorTipo('Despesa'));
    else print('Tipo inválido.');
  } else if (escolha == '2') {
    stdout.write('Digite a categoria: ');
    String cat = stdin.readLineSync()?.trim() ?? '';
    listar(sistema.filtrarPorCategoria(cat));
  } else {
    print('Opção inválida.');
  }
}

void remover(GerenciadorFinanceiro sistema) {
  listar(sistema.lista);
  if (sistema.lista.isEmpty) return;

  stdout.write('Digite o ID para remover: ');
  try {
    int id = int.parse(stdin.readLineSync() ?? '');
    if (sistema.remover(id)) {
      print('Removido com sucesso!');
    } else {
      print('ID não encontrado.');
    }
  } catch (e) {
    print('Erro: Digite um número de ID válido.');
  }
}