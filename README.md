# Aplicativo de Flashcards para Aprendizado de Idiomas

Este é um aplicativo Flutter simples desenvolvido como parte de um projeto acadêmico. O aplicativo permite aos usuários praticar vocabulário em diferentes idiomas usando flashcards.

## Sobre o Projeto

O aplicativo foi desenvolvido para demonstrar conceitos básicos de programação em Dart e Flutter, incluindo:
- Navegação entre telas
- Gerenciamento de estado
- Interface de usuário interativa
- Dados em memória
- Estruturação básica de um aplicativo Flutter

## Funcionalidades

- Seleção de idioma de aprendizado (Português para Inglês, Espanhol ou Francês)
- 10 palavras comuns do dia a dia em cada idioma
- Visualização de uma palavra por vez em português
- Botão para revelar a tradução
- Navegação entre palavras (anterior/próximo)
- Contador de progresso
- Interface simples e intuitiva

## Como Usar

1. Na tela inicial, escolha o idioma que deseja praticar:
   - Português → Inglês
   - Português → Espanhol
   - Português → Francês

2. Na tela de flashcards:
   - Veja a palavra em português
   - Clique em "Mostrar Tradução" para ver a palavra no idioma escolhido
   - Use as setas para navegar entre as palavras
   - Acompanhe seu progresso pelo contador (ex: 1/10)

## Características Técnicas

- Funciona offline (sem necessidade de internet)
- Dados armazenados diretamente no código
- Não utiliza banco de dados
- Compatível com Android
- Interface minimalista e funcional

## Requisitos

- Flutter SDK
- Android Studio ou VS Code com extensões Flutter/Dart
- Emulador Android ou dispositivo físico para teste

## Estrutura do Código

O código está organizado de forma simples e direta:

- `main.dart`: Contém todo o código do aplicativo
  - Classe `Cartao`: Representa um par de palavras (português e tradução)
  - Função `pegarCartoes`: Retorna a lista de palavras do idioma selecionado
  - `TelaSelecaoIdioma`: Tela inicial para escolha do idioma
  - `TelaFlashcard`: Tela principal com os flashcards

## Desenvolvimento

Este projeto foi desenvolvido como parte de uma atividade acadêmica com os seguintes objetivos:
- Demonstrar compreensão básica de Flutter e Dart
- Criar uma interface funcional e intuitiva
- Implementar navegação entre telas
- Gerenciar estado da aplicação
- Organizar código de forma legível

## Como Executar

1. Clone o repositório
2. Execute `flutter pub get` para instalar as dependências
3. Inicie um emulador Android ou conecte um dispositivo
4. Execute `flutter run` para iniciar o aplicativo

## Contexto Acadêmico

Este projeto foi desenvolvido como parte da atividade N1 de Desenvolvimento Mobile, com o objetivo de criar um aplicativo simples de flashcards para aprendizado de idiomas, demonstrando o uso dos principais elementos da linguagem Dart e do framework Flutter.

### Requisitos da Atividade

O aplicativo deveria atender aos seguintes requisitos:
- Funcionar sem conexão com internet
- Armazenar dados diretamente no código (em memória)
- Não utilizar banco de dados
- Funcionar corretamente no simulador Android do VS Code
- Ter interface simples, funcional e intuitiva
- Conter 10 palavras para tradução
- Permitir seleção de idioma de aprendizado
- Mostrar uma palavra por vez em português
- Permitir revelar a tradução
- Possibilitar navegação entre as palavras
