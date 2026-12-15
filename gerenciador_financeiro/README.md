# Meu Gerenciador Financeiro

**Trilha:** Desenvolvimento Mobile  
**Tecnologia:** Dart (aplicação de terminal)  
**Integrantes:** Thaylanny Oliveira Santos  
**Projeto:** Desafio 3 — Meu Gerenciador Financeiro

## Sobre o projeto

Aplicação executada no terminal para registrar e organizar receitas e despesas. Os dados ficam armazenados em memória enquanto o programa está em execução; ao encerrar, os registros são perdidos, conforme solicitado no desafio.

## Funcionalidades

- Cadastro de receitas e despesas com ID, descrição, valor, tipo e categoria.
- Listagem de todas as movimentações.
- Filtro por tipo ou categoria.
- Remoção por identificador, com atualização automática dos totais.
- Resumo assíncrono com total de receitas, despesas, saldo e gastos por categoria.
- Validação de campos vazios, tipo, identificador e valores numéricos positivos e finitos.
- Leitura de valores nos formatos `1500,50` e `1.500,50` (também aceita decimal com ponto).
- Exibição padronizada de valores em reais, com separadores brasileiros e duas casas decimais.
- Agrupamento de despesas por categoria sem diferenciar maiúsculas e minúsculas.
- Encerramento educado quando a entrada do terminal é interrompida (EOF/Ctrl+D).
- Tratamento de erros para evitar encerramento inesperado.

## Estrutura do projeto

```text
gerenciador_financeiro/
├── bin/
│   └── gerenciador_financeiro.dart
├── lib/
│   ├── gerenciador_financeiro.dart
│   └── src/
│       ├── moeda.dart
│       ├── movimentacao.dart
│       └── servico_financeiro.dart
├── test/
│   ├── entrada_terminal_test.dart
│   └── servico_financeiro_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Como executar

É necessário ter o Dart SDK 3.0 ou superior instalado.

1. Abra o terminal dentro da pasta `gerenciador_financeiro`.
2. Instale as dependências:

   ```bash
   dart pub get
   ```

3. Execute o programa:

   ```bash
   dart run
   ```

   Se preferir indicar o arquivo diretamente:

   ```bash
   dart run bin/gerenciador_financeiro.dart
   ```

## Como executar os testes

```bash
dart test
```

Para verificar a análise estática:

```bash
dart analyze
```

## Sugestão de roteiro para o vídeo

1. Apresentar o nome do projeto, a trilha e a integrante.
2. Executar `dart run` e mostrar a mensagem de boas-vindas e o menu.
3. Cadastrar uma receita (ex.: Salário, R$ 2.500,00, categoria Renda).
4. Cadastrar duas despesas (ex.: Mercado, R$ 300,00, Alimentação; Ônibus, R$ 80,00, Transporte).
5. Listar as movimentações e mostrar os identificadores.
6. Filtrar por tipo e depois por categoria.
7. Consultar o resumo e mostrar a mensagem de carregamento, os totais, o saldo e os gastos por categoria.
8. Remover uma movimentação pelo ID e consultar o resumo novamente para mostrar a atualização.
9. Demonstrar uma entrada inválida (por exemplo, valor zero ou opção inexistente) e mostrar que o programa continua funcionando.
10. Encerrar escolhendo a opção 0.

## Uso de inteligência artificial

A inteligência artificial foi utilizada como apoio para estruturar o projeto, elaborar uma primeira versão do código, organizar a documentação e sugerir testes. O código deve ser revisado e executado pelos integrantes. As funcionalidades foram organizadas em classes e métodos para facilitar a compreensão, e os testes automatizados ajudam a verificar os cálculos, filtros, remoção e validações.

## Observação

As movimentações são mantidas apenas em memória durante a execução. Não há banco de dados, Flutter ou API externa, conforme as orientações do desafio.
