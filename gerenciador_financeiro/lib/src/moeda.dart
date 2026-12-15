/// Converte valores digitados em formato brasileiro ou decimal com ponto.
///
/// Exemplos aceitos: `1500`, `1500,50`, `1.500,50` e `1500.50`.
/// Retorna `null` quando o texto não representa um valor monetário válido.
double? parseValorMoeda(String texto) {
  final valor = texto.trim().replaceAll(RegExp(r'\s+'), '');
  if (valor.isEmpty) return null;

  if (valor.contains(',')) {
    if (valor.indexOf(',') != valor.lastIndexOf(',')) return null;

    final partes = valor.split(',');
    final parteInteira = partes[0];
    final parteDecimal = partes[1];
    if (!RegExp(r'^\d{1,2}$').hasMatch(parteDecimal)) return null;

    final inteiroNormalizado = _normalizarParteInteira(parteInteira);
    if (inteiroNormalizado == null) return null;

    return double.tryParse('$inteiroNormalizado.$parteDecimal');
  }

  if (valor.contains('.')) {
    // Sem vírgula, grupos de três dígitos após pontos são milhares.
    if (RegExp(r'^\d{1,3}(?:\.\d{3})+$').hasMatch(valor)) {
      return double.tryParse(valor.replaceAll('.', ''));
    }

    // Mantém também a compatibilidade com o formato decimal com ponto.
    if (RegExp(r'^\d+\.\d{1,2}$').hasMatch(valor)) {
      return double.tryParse(valor);
    }

    return null;
  }

  if (!RegExp(r'^\d+$').hasMatch(valor)) return null;
  return double.tryParse(valor);
}

String? _normalizarParteInteira(String parteInteira) {
  if (parteInteira.contains('.')) {
    if (!RegExp(r'^\d{1,3}(?:\.\d{3})+$').hasMatch(parteInteira)) {
      return null;
    }
    return parteInteira.replaceAll('.', '');
  }

  if (!RegExp(r'^\d+$').hasMatch(parteInteira)) return null;
  return parteInteira;
}

/// Formata um valor em reais no padrão brasileiro, com duas casas decimais.
String formatarMoeda(double valor) {
  if (!valor.isFinite) {
    throw ArgumentError.value(valor, 'valor', 'Deve ser um número finito.');
  }

  final partes = valor.abs().toStringAsFixed(2).split('.');
  final inteiro = partes[0];
  final buffer = StringBuffer();
  for (var i = 0; i < inteiro.length; i++) {
    if (i > 0 && (inteiro.length - i) % 3 == 0) buffer.write('.');
    buffer.write(inteiro[i]);
  }

  final sinal = valor < 0 ? '-' : '';
  return '${sinal}R\$ ${buffer.toString()},${partes[1]}';
}
