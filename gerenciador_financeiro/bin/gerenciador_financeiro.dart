import 'dart:io';

import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';

final ServicoFinanceiro financeiro = ServicoFinanceiro();
bool _entradaEncerrada = false;

Future<void> main() async {
  print('');
  print('==================================================');
  print('          MEU GERENCIADOR FINANCEIRO');
  print('       Organização hoje, tranquilidade amanhã!');
  print('==================================================');
  print('Bem-vindo(a)! Vamos cuidar do seu dinheiro?');

  var executando = true;
  while (executando) {
    _mostrarMenu();
    final opcaoLida = _lerLinha();
    if (opcaoLida == null) {
      _mostrarEncerramentoPorEntrada();
      break;
    }

    final opcao = opcaoLida.trim();
    try {
      switch (opcao) {
        case '1':
          _cadastrarMovimentacao();
          break;
        case '2':
          _listarMovimentacoes();
          break;
        case '3':
          _filtrarMovimentacoes();
          break;
        case '4':
          _removerMovimentacao();
          break;
        case '5':
          await _mostrarResumo();
          break;
        case '0':
          executando = false;
          print('\nObrigada por utilizar o Meu Gerenciador Financeiro!');
          break;
        default:
          print('\nOpção inválida. Escolha uma opção de 0 a 5.');
          break;
      }
    } catch (erro) {
      print('\nNão foi possível concluir a operação: $erro');
    }

    if (_entradaEncerrada) {
      _mostrarEncerramentoPorEntrada();
      break;
    }

    if (executando) {
      print('\nPressione ENTER para voltar ao menu...');
      _lerLinha();
      if (_entradaEncerrada) {
        _mostrarEncerramentoPorEntrada();
        break;
      }
    }
  }
}

String? _lerLinha() {
  final linha = stdin.readLineSync();
  if (linha == null) _entradaEncerrada = true;
  return linha;
}

void _mostrarEncerramentoPorEntrada() {
  print('\nEntrada encerrada. Programa finalizado. Obrigado por utilizar o Meu Gerenciador Financeiro!');
}

void _mostrarMenu() {
  print('\n-------------------- MENU --------------------');
  print('1 - Cadastrar receita ou despesa');
  print('2 - Consultar todas as movimentações');
  print('3 - Filtrar movimentações');
  print('4 - Remover movimentação');
  print('5 - Consultar resumo financeiro');
  print('0 - Sair');
  stdout.write('Digite sua opção: ');
}

void _cadastrarMovimentacao() {
  print('\n--- NOVA MOVIMENTAÇÃO ---');
  stdout.write('Tipo (1 - Receita | 2 - Despesa): ');
  final opcaoTipoLida = _lerLinha();
  if (opcaoTipoLida == null) return;

  final tipo = switch (opcaoTipoLida.trim()) {
    '1' => 'receita',
    '2' => 'despesa',
    _ => '',
  };
  if (tipo.isEmpty) {
    print('Tipo inválido. Cadastro cancelado.');
    return;
  }

  stdout.write('Descrição: ');
  final descricao = _lerLinha();
  if (descricao == null) return;

  stdout.write('Valor (ex.: 1500,50 ou 1.500,50): ');
  final textoValor = _lerLinha();
  if (textoValor == null) return;
  final valor = parseValorMoeda(textoValor);

  if (valor == null || !valor.isFinite || valor <= 0) {
    print('Valor inválido. Informe um número positivo e finito.');
    return;
  }

  stdout.write('Categoria (ex.: salário, alimentação, transporte): ');
  final categoria = _lerLinha();
  if (categoria == null) return;

  final movimentacao = financeiro.adicionar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );
  print('Movimentação cadastrada com sucesso! ID: ${movimentacao.id}');
}

void _listarMovimentacoes() {
  print('\n--- TODAS AS MOVIMENTAÇÕES ---');
  final lista = financeiro.movimentacoes;
  if (lista.isEmpty) {
    print('Nenhuma movimentação cadastrada.');
    return;
  }
  for (final movimentacao in lista) {
    print(movimentacao);
  }
}

void _filtrarMovimentacoes() {
  print('\n--- FILTRAR MOVIMENTAÇÕES ---');
  print('1 - Por tipo');
  print('2 - Por categoria');
  stdout.write('Escolha: ');
  final opcaoLida = _lerLinha();
  if (opcaoLida == null) return;
  final opcao = opcaoLida.trim();

  List<Movimentacao> resultado;
  if (opcao == '1') {
    stdout.write('Tipo (receita/despesa): ');
    final tipoLido = _lerLinha();
    if (tipoLido == null) return;
    final tipo = tipoLido.trim().toLowerCase();
    if (tipo != 'receita' && tipo != 'despesa') {
      print('Tipo inválido.');
      return;
    }
    resultado = financeiro.filtrarPorTipo(tipo);
  } else if (opcao == '2') {
    stdout.write('Categoria: ');
    final categoria = _lerLinha();
    if (categoria == null) return;
    if (categoria.trim().isEmpty) {
      print('A categoria não pode ficar vazia.');
      return;
    }
    resultado = financeiro.filtrarPorCategoria(categoria);
  } else {
    print('Opção inválida.');
    return;
  }

  if (resultado.isEmpty) {
    print('Nenhuma movimentação encontrada para esse filtro.');
  } else {
    print('\nResultado:');
    for (final movimentacao in resultado) {
      print(movimentacao);
    }
  }
}

void _removerMovimentacao() {
  print('\n--- REMOVER MOVIMENTAÇÃO ---');
  stdout.write('Informe o ID que deseja remover: ');
  final idLido = _lerLinha();
  if (idLido == null) return;
  final id = int.tryParse(idLido.trim());
  if (id == null || id <= 0) {
    print('Identificador inválido.');
    return;
  }
  if (financeiro.remover(id)) {
    print('Movimentação #$id removida. Os totais foram atualizados.');
  } else {
    print('Não existe movimentação com o ID $id.');
  }
}

Future<void> _mostrarResumo() async {
  print('\n--- RESUMO FINANCEIRO ---');
  print('Carregando resumo financeiro...');
  final resumo = await financeiro.carregarResumo();

  final receitas = resumo['receitas'] as double;
  final despesas = resumo['despesas'] as double;
  final saldo = resumo['saldo'] as double;
  final categorias = resumo['categorias'] as Map<String, double>;

  print('\n========== SEU RESUMO ==========');
  print('Total de receitas: ${formatarMoeda(receitas)}');
  print('Total de despesas: ${formatarMoeda(despesas)}');
  print('Saldo disponível:  ${formatarMoeda(saldo)}');
  print('\nGastos por categoria:');
  if (categorias.isEmpty) {
    print('Nenhuma despesa cadastrada.');
  } else {
    final ordenadas = categorias.entries.toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));
    for (final item in ordenadas) {
      print('- ${item.key}: ${formatarMoeda(item.value)}');
    }
  }
  print('================================');
}
