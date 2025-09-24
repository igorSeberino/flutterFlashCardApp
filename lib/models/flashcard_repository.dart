import '../models/flashcard.dart';

class FlashcardRepository {
  static List<Flashcard> getFlashcards(String language) {
    switch (language) {
      case 'Inglês':
        return [
          Flashcard(wordPt: 'Casa', wordOther: 'House'),
          Flashcard(wordPt: 'Cachorro', wordOther: 'Dog'),
          Flashcard(wordPt: 'Gato', wordOther: 'Cat'),
          Flashcard(wordPt: 'Livro', wordOther: 'Book'),
          Flashcard(wordPt: 'Mesa', wordOther: 'Table'),
          Flashcard(wordPt: 'Cadeira', wordOther: 'Chair'),
          Flashcard(wordPt: 'Janela', wordOther: 'Window'),
          Flashcard(wordPt: 'Porta', wordOther: 'Door'),
          Flashcard(wordPt: 'Carro', wordOther: 'Car'),
          Flashcard(wordPt: 'Árvore', wordOther: 'Tree'),
        ];
      case 'Espanhol':
        return [
          Flashcard(wordPt: 'Casa', wordOther: 'Casa'),
          Flashcard(wordPt: 'Cachorro', wordOther: 'Perro'),
          Flashcard(wordPt: 'Gato', wordOther: 'Gato'),
          Flashcard(wordPt: 'Livro', wordOther: 'Libro'),
          Flashcard(wordPt: 'Mesa', wordOther: 'Mesa'),
          Flashcard(wordPt: 'Cadeira', wordOther: 'Silla'),
          Flashcard(wordPt: 'Janela', wordOther: 'Ventana'),
          Flashcard(wordPt: 'Porta', wordOther: 'Puerta'),
          Flashcard(wordPt: 'Carro', wordOther: 'Coche'),
          Flashcard(wordPt: 'Árvore', wordOther: 'Árbol'),
        ];
      case 'Francês':
        return [
          Flashcard(wordPt: 'Casa', wordOther: 'Maison'),
          Flashcard(wordPt: 'Cachorro', wordOther: 'Chien'),
          Flashcard(wordPt: 'Gato', wordOther: 'Chat'),
          Flashcard(wordPt: 'Livro', wordOther: 'Livre'),
          Flashcard(wordPt: 'Mesa', wordOther: 'La table'),
          Flashcard(wordPt: 'Cadeira', wordOther: 'Chaise'),
          Flashcard(wordPt: 'Janela', wordOther: 'Fenêtre'),
          Flashcard(wordPt: 'Porta', wordOther: 'Porte'),
          Flashcard(wordPt: 'Carro', wordOther: 'Voiture'),
          Flashcard(wordPt: 'Árvore', wordOther: 'Arbre'),
        ];
      default:
        return [];
    }
  }
}
