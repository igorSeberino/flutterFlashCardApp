import 'package:flutter/material.dart';

void main() {
  runApp(FlashcardApp());
}

// Classe para representar um cartão
class Cartao {
  String palavraPt;
  String palavraOutroIdioma;

  Cartao(this.palavraPt, this.palavraOutroIdioma);
}

// Lista de cartões para cada idioma
List<Cartao> pegarCartoes(String idioma) {
  if (idioma == 'Inglês') {
    return [
      Cartao('Casa', 'House'),
      Cartao('Cachorro', 'Dog'),
      Cartao('Gato', 'Cat'),
      Cartao('Livro', 'Book'),
      Cartao('Mesa', 'Table'),
      Cartao('Cadeira', 'Chair'),
      Cartao('Janela', 'Window'),
      Cartao('Porta', 'Door'),
      Cartao('Carro', 'Car'),
      Cartao('Árvore', 'Tree'),
    ];
  } else if (idioma == 'Espanhol') {
    return [
      Cartao('Casa', 'Casa'),
      Cartao('Cachorro', 'Perro'),
      Cartao('Gato', 'Gato'),
      Cartao('Livro', 'Libro'),
      Cartao('Mesa', 'Mesa'),
      Cartao('Cadeira', 'Silla'),
      Cartao('Janela', 'Ventana'),
      Cartao('Porta', 'Puerta'),
      Cartao('Carro', 'Coche'),
      Cartao('Árvore', 'Árbol'),
    ];
  } else {
    return [
      Cartao('Casa', 'La maison'),
      Cartao('Cachorro', 'Le chien'),
      Cartao('Gato', 'Le chat'),
      Cartao('Livro', 'Le livre'),
      Cartao('Mesa', 'La table'),
      Cartao('Cadeira', 'La chaise'),
      Cartao('Janela', 'La fenêtre'),
      Cartao('Porta', 'La porte'),
      Cartao('Carro', 'La voiture'),
      Cartao('Árvore', "L'arbre"),
    ];
  }
}

// Classe principal do app
class FlashcardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TelaSelecaoIdioma(),
    );
  }
}

// Tela para escolher o idioma
class TelaSelecaoIdioma extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Escolha o Idioma'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Selecione um idioma:',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            // Botão para inglês
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaFlashcard(idioma: 'Inglês'),
                  ),
                );
              },
              child: Text('Português - Inglês'),
            ),
            SizedBox(height: 10),
            // Botão para espanhol
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaFlashcard(idioma: 'Espanhol'),
                  ),
                );
              },
              child: Text('Português - Espanhol'),
            ),
            SizedBox(height: 10),
            // Botão para francês
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaFlashcard(idioma: 'Francês'),
                  ),
                );
              },
              child: Text('Português - Francês'),
            ),
          ],
        ),
      ),
    );
  }
}

// Tela dos flashcards
class TelaFlashcard extends StatefulWidget {
  final String idioma;

  TelaFlashcard({required this.idioma});

  @override
  _TelaFlashcardState createState() => _TelaFlashcardState();
}

class _TelaFlashcardState extends State<TelaFlashcard> {
  // Variáveis para controlar o estado
  late List<Cartao> cartoes;
  int cartaoAtual = 0;
  bool mostrarTraducao = false;

  @override
  void initState() {
    super.initState();
    // Pegar os cartões do idioma selecionado
    cartoes = pegarCartoes(widget.idioma);
  }

  // Funções para navegar entre os cartões
  void proximoCartao() {
    setState(() {
      if (cartaoAtual < cartoes.length - 1) {
        cartaoAtual++;
        mostrarTraducao = false;
      }
    });
  }

  void cartaoAnterior() {
    setState(() {
      if (cartaoAtual > 0) {
        cartaoAtual--;
        mostrarTraducao = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flashcards - ${widget.idioma}'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Palavra em português
            Text(
              cartoes[cartaoAtual].palavraPt,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            // Mostrar tradução ou botão para revelar
            if (mostrarTraducao)
              Text(
                cartoes[cartaoAtual].palavraOutroIdioma,
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.blue,
                ),
              )
            else
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    mostrarTraducao = true;
                  });
                },
                child: Text('Mostrar Tradução'),
              ),
            SizedBox(height: 30),
            // Botões de navegação
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: cartaoAnterior,
                ),
                Text('${cartaoAtual + 1} / ${cartoes.length}'),
                IconButton(
                  icon: Icon(Icons.arrow_forward),
                  onPressed: proximoCartao,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
