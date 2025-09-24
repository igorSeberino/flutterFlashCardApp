import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../models/flashcard_repository.dart';

class FlashcardScreen extends StatefulWidget {
  final String language;
  const FlashcardScreen({Key? key, required this.language}) : super(key: key);

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  late List<Flashcard> flashcards;
  int currentIndex = 0;
  bool showTranslation = false;

  @override
  void initState() {
    super.initState();
    flashcards = FlashcardRepository.getFlashcards(widget.language);
  }

  void nextCard() {
    setState(() {
      if (currentIndex < flashcards.length - 1) {
        currentIndex++;
        showTranslation = false;
      }
    });
  }

  void previousCard() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
        showTranslation = false;
      }
    });
  }

  void revealTranslation() {
    setState(() {
      showTranslation = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = flashcards[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('Flashcards - ${widget.language}'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                card.wordPt,
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              if (showTranslation)
                Text(
                  card.wordOther,
                  style: const TextStyle(fontSize: 28, color: Colors.blueAccent),
                )
              else
                ElevatedButton(
                  onPressed: revealTranslation,
                  child: const Text('Revelar Tradução'),
                ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: previousCard,
                  ),
                  Text('${currentIndex + 1} / ${flashcards.length}'),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: nextCard,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
