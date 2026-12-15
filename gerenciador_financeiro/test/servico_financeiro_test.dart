import 'package:test/test.dart';
import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';

void main() {
  group('ServicoFinanceiro', () {
    late ServicoFinanceiro servico;

    setUp(() {
      servico = ServicoFinanceiro();
    });

    test('cadastra receitas e despesas e calcula saldo', () {
      servico.adicionar(
        descricao: 'Salário', valor: 2500, tipo: 'receita', categoria: 'Renda');
      servico.adicionar(
        descricao: 'Mercado', valor: 350, tipo: 'despesa', categoria: 'Alimentação');

      expect(servico.totalReceitas, 2500);
      expect(servico.totalDespesas, 350);
      expect(servico.saldo, 2150);
      expect(servico.movimentacoes.length, 2);
    });

    test('gera identificadores únicos', () {
      final primeira = servico.adicionar(
        descricao: 'A', valor: 10, tipo: 'receita', categoria: 'Renda');
      final segunda = servico.adicionar(
        descricao: 'B', valor: 20, tipo: 'receita', categoria: 'Renda');
      expect(primeira.id, isNot(equals(segunda.id)));
    });

    test('filtra por tipo e categoria', () {
      servico.adicionar(
        descricao: 'Salário', valor: 2000, tipo: 'receita', categoria: 'Renda');
      servico.adicionar(
        descricao: 'Almoço', valor: 30, tipo: 'despesa', categoria: 'Alimentação');

      expect(servico.filtrarPorTipo('despesa').length, 1);
      expect(servico.filtrarPorCategoria('alimentação').length, 1);
    });

    test('remove registro e atualiza os totais', () {
      final item = servico.adicionar(
        descricao: 'Conta', valor: 100, tipo: 'despesa', categoria: 'Casa');

      expect(servico.remover(item.id), isTrue);
      expect(servico.remover(item.id), isFalse);
      expect(servico.totalDespesas, 0);
    });

    test('agrupa despesas por categoria', () {
      servico.adicionar(
        descricao: 'Almoço', valor: 25, tipo: 'despesa', categoria: 'Alimentação');
      servico.adicionar(
        descricao: 'Jantar', valor: 35, tipo: 'despesa', categoria: 'Alimentação');
      servico.adicionar(
        descricao: 'Ônibus', valor: 8, tipo: 'despesa', categoria: 'Transporte');
      servico.adicionar(
        descricao: 'Salário', valor: 1000, tipo: 'receita', categoria: 'Renda');

      expect(servico.gastosPorCategoria()['Alimentação'], 60);
      expect(servico.gastosPorCategoria()['Transporte'], 8);
      expect(servico.gastosPorCategoria().containsKey('Renda'), isFalse);
    });

    test('rejeita valores inválidos e campos vazios', () {
      expect(
        () => servico.adicionar(
          descricao: 'Teste', valor: 0, tipo: 'despesa', categoria: 'Casa'),
        throwsArgumentError,
      );
      expect(
        () => servico.adicionar(
          descricao: ' ', valor: 10, tipo: 'despesa', categoria: 'Casa'),
        throwsArgumentError,
      );
      expect(
        () => servico.adicionar(
          descricao: 'Teste', valor: 10, tipo: 'despesa', categoria: ' '),
        throwsArgumentError,
      );
    });

    test('permite saldo negativo', () {
      servico.adicionar(
        descricao: 'Conta', valor: 150, tipo: 'despesa', categoria: 'Casa');
      expect(servico.saldo, -150);
    });

    test('resumo assíncrono retorna os totais', () async {
      servico.adicionar(
        descricao: 'Salário', valor: 1000, tipo: 'receita', categoria: 'Renda');
      final resumo = await servico.carregarResumo();
      expect(resumo['receitas'], 1000);
      expect(resumo['saldo'], 1000);
    });
  });

  group('Validações e qualidade dos valores', () {
    late ServicoFinanceiro servico;

    setUp(() {
      servico = ServicoFinanceiro();
    });

    test('rejeita tipo de movimentação inválido', () {
      expect(
        () => servico.adicionar(
          descricao: 'Teste',
          valor: 10,
          tipo: 'transferencia',
          categoria: 'Outros',
        ),
        throwsArgumentError,
      );
    });

    test('rejeita valores NaN e infinitos', () {
      for (final valor in [double.nan, double.infinity, double.negativeInfinity]) {
        expect(
          () => servico.adicionar(
            descricao: 'Teste',
            valor: valor,
            tipo: 'despesa',
            categoria: 'Outros',
          ),
          throwsArgumentError,
        );
      }
    });

    test('agrupa categorias sem diferenciar maiúsculas e minúsculas', () {
      servico.adicionar(
        descricao: 'Almoço',
        valor: 25,
        tipo: 'despesa',
        categoria: 'Alimentação',
      );
      servico.adicionar(
        descricao: 'Jantar',
        valor: 35,
        tipo: 'despesa',
        categoria: 'alimentação',
      );
      servico.adicionar(
        descricao: 'Lanche',
        valor: 10,
        tipo: 'despesa',
        categoria: 'ALIMENTAÇÃO',
      );

      final gastos = servico.gastosPorCategoria();
      expect(gastos.length, 1);
      expect(gastos['Alimentação'], 70);
    });

    test('calcula corretamente o saldo após muitas operações', () {
      for (var i = 0; i < 1000; i++) {
        servico.adicionar(
          descricao: 'Receita $i',
          valor: 100,
          tipo: 'receita',
          categoria: 'Renda',
        );
        servico.adicionar(
          descricao: 'Despesa $i',
          valor: 35,
          tipo: 'despesa',
          categoria: 'Casa',
        );
      }

      expect(servico.totalReceitas, 100000);
      expect(servico.totalDespesas, 35000);
      expect(servico.saldo, 65000);
      expect(servico.movimentacoes.length, 2000);
    });
  });

  group('Funções de moeda', () {
    test('interpreta valores com vírgula e separador de milhar', () {
      expect(parseValorMoeda('1500,50'), 1500.50);
      expect(parseValorMoeda('1.500,50'), 1500.50);
      expect(parseValorMoeda('1500.50'), 1500.50);
      expect(parseValorMoeda('2500'), 2500);
    });

    test('rejeita formatos monetários inválidos', () {
      expect(parseValorMoeda(''), isNull);
      expect(parseValorMoeda('1.50.00,25'), isNull);
      expect(parseValorMoeda('1,234'), isNull);
      expect(parseValorMoeda('NaN'), isNull);
      expect(parseValorMoeda('Infinity'), isNull);
    });

    test('formata valores em reais no padrão brasileiro', () {
      expect(formatarMoeda(2500), 'R\$ 2.500,00');
      expect(formatarMoeda(1234567.89), 'R\$ 1.234.567,89');
      expect(formatarMoeda(-2500), '-R\$ 2.500,00');
    });

    test('a listagem utiliza o mesmo formato de moeda', () {
      final movimentacao = Movimentacao(
        id: 1,
        descricao: 'Salário',
        valor: 2500,
        tipo: 'receita',
        categoria: 'Renda',
      );

      expect(movimentacao.toString(), contains('+ R\$ 2.500,00'));
    });
  });
}
