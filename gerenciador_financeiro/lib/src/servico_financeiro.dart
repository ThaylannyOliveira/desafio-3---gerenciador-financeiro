import 'movimentacao.dart';

class ServicoFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  List<Movimentacao> get movimentacoes =>
      List.unmodifiable(_movimentacoes);

  double get totalReceitas => _somarPorTipo('receita');
  double get totalDespesas => _somarPorTipo('despesa');
  double get saldo => totalReceitas - totalDespesas;

  double _somarPorTipo(String tipo) => _movimentacoes
      .where((m) => m.tipo == tipo)
      .fold(0.0, (total, m) => total + m.valor);

  Movimentacao adicionar({
    required String descricao,
    required double valor,
    required String tipo,
    required String categoria,
  }) {
    final descricaoLimpa = descricao.trim();
    final categoriaLimpa = categoria.trim();
    final tipoLimpo = tipo.trim().toLowerCase();

    if (descricaoLimpa.isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }
    if (categoriaLimpa.isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }
    if (tipoLimpo != 'receita' && tipoLimpo != 'despesa') {
      throw ArgumentError('O tipo deve ser receita ou despesa.');
    }
    if (!valor.isFinite || valor <= 0) {
      throw ArgumentError('O valor deve ser numérico, finito e maior que zero.');
    }

    final movimentacao = Movimentacao(
      id: _proximoId++,
      descricao: descricaoLimpa,
      valor: valor,
      tipo: tipoLimpo,
      categoria: categoriaLimpa,
    );
    _movimentacoes.add(movimentacao);
    return movimentacao;
  }

  bool remover(int id) {
    final indice = _movimentacoes.indexWhere((m) => m.id == id);
    if (indice == -1) return false;
    _movimentacoes.removeAt(indice);
    return true;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    final tipoLimpo = tipo.trim().toLowerCase();
    return _movimentacoes.where((m) => m.tipo == tipoLimpo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final busca = categoria.trim().toLowerCase();
    return _movimentacoes
        .where((m) => m.categoria.toLowerCase() == busca)
        .toList();
  }

  Map<String, double> gastosPorCategoria() {
    final valoresPorChave = <String, double>{};
    final nomesOriginais = <String, String>{};

    for (final movimentacao in _movimentacoes.where((m) => m.ehDespesa)) {
      final chave = movimentacao.categoria.toLowerCase();
      nomesOriginais.putIfAbsent(chave, () => movimentacao.categoria);
      valoresPorChave.update(
        chave,
        (valorAtual) => valorAtual + movimentacao.valor,
        ifAbsent: () => movimentacao.valor,
      );
    }

    // Preserva a primeira grafia cadastrada, mas agrupa sem diferenciar caixa.
    return {
      for (final item in valoresPorChave.entries)
        nomesOriginais[item.key]!: item.value,
    };
  }

  Future<Map<String, Object>> carregarResumo() async {
    await Future.delayed(const Duration(seconds: 2));
    return {
      'receitas': totalReceitas,
      'despesas': totalDespesas,
      'saldo': saldo,
      'categorias': gastosPorCategoria(),
    };
  }
}
