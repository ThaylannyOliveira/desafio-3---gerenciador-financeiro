import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

void main() {
  test('encerra educadamente quando a entrada do terminal chega ao fim', () async {
    final resultado = await Process.run(
      Platform.resolvedExecutable,
      ['run', 'bin/gerenciador_financeiro.dart'],
      workingDirectory: Directory.current.path,
      stdoutEncoding: utf8,
      stderrEncoding: utf8,
    );

    final saida = resultado.stdout as String;
    expect(resultado.exitCode, 0);
    expect(saida, contains('Entrada encerrada. Programa finalizado.'));
    expect(saida, isNot(contains('Opção inválida.')));
  });
}
