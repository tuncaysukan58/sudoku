import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../core/sudoku_generator.dart';
import '../widgets/sudoku_board.dart';
import '../widgets/numpad.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku'),
        actions: [
          PopupMenuButton<Difficulty>(
            icon: const Icon(Icons.settings),
            onSelected: (Difficulty difficulty) {
              context.read<GameProvider>().startNewGame(difficulty);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<Difficulty>>[
              const PopupMenuItem<Difficulty>(
                value: Difficulty.easy,
                child: Text('Kolay'),
              ),
              const PopupMenuItem<Difficulty>(
                value: Difficulty.medium,
                child: Text('Orta'),
              ),
              const PopupMenuItem<Difficulty>(
                value: Difficulty.hard,
                child: Text('Zor'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<GameProvider>(
          builder: (context, game, child) {
            return Column(
              children: [
                _buildHeader(context, game),
                const SizedBox(height: 10),
                const Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: SudokuBoard(),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Numpad(),
                const SizedBox(height: 20),
                if (game.isGameOver) _buildGameOver(context, game),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, GameProvider game) {
    String diffText;
    switch (game.currentDifficulty) {
      case Difficulty.easy:
        diffText = 'Kolay';
        break;
      case Difficulty.medium:
        diffText = 'Orta';
        break;
      case Difficulty.hard:
        diffText = 'Zor';
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Seviye: $diffText', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text('Hatalar: ${game.mistakes}/${game.maxMistakes}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: game.mistakes > 0 ? Colors.red : null)),
          Text(game.formattedTime, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildGameOver(BuildContext context, GameProvider game) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            game.isGameWon ? 'Tebrikler, Kazandın!' : 'Oyun Bitti, Kaybettin!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: game.isGameWon ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => context.read<GameProvider>().startNewGame(game.currentDifficulty),
            child: const Text('Yeni Oyun'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
