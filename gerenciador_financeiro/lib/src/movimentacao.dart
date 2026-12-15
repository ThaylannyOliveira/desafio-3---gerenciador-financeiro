import 'moeda.dart';

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final String tipo;
  final String categoria;
  final DateTime data;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
    DateTime? data,
  }) : data = data ?? DateTime.now();

  bool get ehReceita => tipo == 'receita';
  bool get ehDespesa => tipo == 'despesa';

  @override
  String toString() {
    final sinal = ehReceita ? '+' : '-';
    return '#$id | ${tipo.toUpperCase()} | $descricao | '
        '$sinal ${formatarMoeda(valor)} | $categoria | '
        '${data.day.toString().padLeft(2, '0')}/'
        '${data.month.toString().padLeft(2, '0')}/${data.year}';
  }
}
