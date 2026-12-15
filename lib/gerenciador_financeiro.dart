class Movimentacao {
  int id;
  String descricao;
  double valor;
  String tipo; // 'Receita' ou 'Despesa'
  String categoria;

  Movimentacao(this.id, this.descricao, this.valor, this.tipo, this.categoria);
}

class GerenciadorFinanceiro {
  List<Movimentacao> lista = [];
  int contadorId = 1;

  void cadastrar(String descricao, double valor, String tipo, String categoria) {
    var nova = Movimentacao(contadorId, descricao, valor, tipo, categoria);
    lista.add(nova);
    contadorId++;
  }

  bool remover(int id) {
    int antes = lista.length;
    lista.removeWhere((item) => item.id == id);
    return lista.length < antes;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    return lista.where((item) => item.tipo == tipo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return lista
        .where((item) => item.categoria.toLowerCase() == categoria.toLowerCase())
        .toList();
  }

  double totalReceitas() {
    double total = 0;
    for (var item in lista) {
      if (item.tipo == 'Receita') total += item.valor;
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (var item in lista) {
      if (item.tipo == 'Despesa') total += item.valor;
    }
    return total;
  }

  Map<String, double> gastosPorCategoria() {
    Map<String, double> mapa = {};
    for (var item in lista) {
      if (item.tipo == 'Despesa') {
        mapa[item.categoria] = (mapa[item.categoria] ?? 0) + item.valor;
      }
    }
    return mapa;
  }

  // Função assíncrona exigida pelo desafio
  Future<void> mostrarResumo() async {
    print('\nCarregando resumo financeiro...');
    await Future.delayed(Duration(seconds: 2));

    double receitas = totalReceitas();
    double despesas = totalDespesas();
    double saldo = receitas - despesas;
    var categorias = gastosPorCategoria();

    print('\n=== RESUMO FINANCEIRO ===');
    print('Receitas: R\$ ${receitas.toStringAsFixed(2)}');
    print('Despesas: R\$ ${despesas.toStringAsFixed(2)}');
    print('Saldo   : R\$ ${saldo.toStringAsFixed(2)}');
    print('--- Gastos por Categoria ---');

    if (categorias.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      categorias.forEach((cat, valor) {
        print('$cat: R\$ ${valor.toStringAsFixed(2)}');
      });
    }
  }
}