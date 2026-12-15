# Meu Gerenciador Financeiro

**Trilha:** Desenvolvimento Mobile  
**Tecnologia:** Dart (aplicação de terminal)  
**Integrante:** Thaylanny Oliveira Santos  
**Projeto:** Desafio 3 — Meu Gerenciador Financeiro

## 1. Sobre o projeto

O Meu Gerenciador Financeiro é uma aplicação desenvolvida em Dart e executada pelo terminal, com o objetivo de registrar e organizar receitas e despesas.

Os dados são armazenados exclusivamente em memória durante a execução do programa. Ao encerrá-lo, as movimentações são perdidas, conforme solicitado no desafio.

## 2. Funcionalidades

- Cadastro de receitas e despesas com ID, descrição, valor, tipo e categoria.
- Listagem de todas as movimentações.
- Filtro de movimentações por tipo ou categoria.
- Remoção de movimentações por identificador, com atualização automática dos totais.
- Resumo assíncrono com total de receitas, despesas, saldo e gastos por categoria.
- Validação de campos vazios, tipos, identificadores e valores numéricos positivos e finitos.
- Leitura de valores nos formatos `1500,50` e `1.500,50`, além de valores decimais com ponto.
- Exibição padronizada de valores em reais, com separadores brasileiros e duas casas decimais.
- Agrupamento de despesas por categoria sem diferenciação entre letras maiúsculas e minúsculas.
- Encerramento adequado quando a entrada do terminal é interrompida (EOF/Ctrl+D).
- Tratamento de erros para evitar encerramentos inesperados.

## 3. Estrutura do projeto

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

## 4. Instalação do Dart SDK

Para executar o projeto, é necessário ter o **Dart SDK 3.0 ou superior** instalado no computador.

O download e as instruções oficiais estão disponíveis em:

https://dart.dev/get-dart

A instalação pode ser realizada conforme o sistema operacional.

### Windows

1. Abra o menu Iniciar, pesquise por **PowerShell** e execute o programa.
2. Execute o seguinte comando:

   ```powershell
   winget install --id=Google.DartSDK -e
   ```

3. Caso apareça uma solicitação para aceitar os termos, digite `S` ou `Y`, conforme solicitado.
4. Após a instalação, feche o PowerShell e abra novamente.
5. Verifique se a instalação foi concluída:

   ```powershell
   dart --version
   ```

Caso o comando não seja reconhecido, pode ser necessário adicionar a pasta `bin` do Dart SDK à variável de ambiente `Path` do Windows.

Para isso:

1. Pesquise por **Editar as variáveis de ambiente do sistema** no menu Iniciar.
2. Clique em **Variáveis de Ambiente**.
3. Localize a variável `Path` e selecione **Editar**.
4. Clique em **Novo** e informe o caminho da pasta `bin` dentro do Dart SDK.
5. Confirme as alterações e abra um novo terminal.

### macOS

Para instalar o Dart no macOS, é necessário utilizar o Homebrew.

Caso ainda não tenha o Homebrew instalado, consulte:

https://brew.sh/

Com o Homebrew instalado, abra o Terminal e execute os comandos abaixo, um de cada vez:

```bash
brew tap dart-lang/dart
brew trust dart-lang/dart
brew install dart
```

Verifique a instalação:

```bash
dart --version
```

### Linux (Ubuntu/Debian)

Para instalar o Dart no Ubuntu ou Debian, siga as instruções oficiais disponíveis em:

https://dart.dev/get-dart

Após adicionar o repositório oficial do Dart, atualize os pacotes e instale o SDK:

```bash
sudo apt-get update && sudo apt-get install dart
```

Verifique a instalação:

```bash
dart --version
```

### Observação sobre Flutter

Caso o Flutter já esteja instalado, não é necessário instalar o Dart separadamente, pois o Flutter inclui o Dart SDK.

## 5. Como executar o projeto

Após instalar o Dart SDK, siga as etapas abaixo:

**1. Abra o terminal na pasta principal do projeto:**

```bash
cd gerenciador_financeiro
```

**2. Instale as dependências:**

```bash
dart pub get
```

**3. Execute a aplicação:**

```bash
dart run
```

Caso prefira indicar o arquivo diretamente:

```bash
dart run bin/gerenciador_financeiro.dart
```

## 6. Como executar os testes

Para executar os testes automatizados do projeto, utilize:

```bash
dart test
```

Para verificar possíveis problemas na análise estática do código, execute:

```bash
dart analyze
```

## 7. Observações finais

- As movimentações são armazenadas exclusivamente em memória durante a execução.
- Não há utilização de banco de dados, armazenamento em arquivos ou persistência de informações.
- O projeto é desenvolvido em Dart e executado pelo terminal.
- Não são utilizadas APIs externas ou funcionalidades do Flutter.

## 8. Referências oficiais

- [Dart SDK — Instalação](https://dart.dev/get-dart)
- [Documentação oficial do Dart](https://dart.dev/docs)
- [Homebrew](https://brew.sh/)
- [Documentação do Dart — Testes](https://dart.dev/tools/dart-test)
