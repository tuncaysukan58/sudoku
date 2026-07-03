import 'dart:async';
import 'package:flutter/foundation.dart';
import '../core/sudoku_generator.dart';
import '../models/sudoku_cell.dart';

class GameProvider extends ChangeNotifier {
  late List<List<SudokuCell>> board;
  Difficulty currentDifficulty = Difficulty.easy;
  SudokuCell? selectedCell;
  
  bool isGameOver = false;
  bool isGameWon = false;
  int mistakes = 0;
  final int maxMistakes = 3;

  Timer? _timer;
  int secondsElapsed = 0;

  final SudokuGenerator _generator = SudokuGenerator();

  GameProvider() {
    startNewGame(Difficulty.easy);
  }

  void startNewGame(Difficulty difficulty) {
    currentDifficulty = difficulty;
    _generator.generate(difficulty);
    
    board = List.generate(9, (row) => List.generate(9, (col) {
      int value = _generator.puzzle[row][col];
      return SudokuCell(
        row: row,
        col: col,
        value: value,
        isFixed: value != 0,
      );
    }));

    selectedCell = null;
    isGameOver = false;
    isGameWon = false;
    mistakes = 0;
    secondsElapsed = 0;
    
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!isGameOver) {
        secondsElapsed++;
        notifyListeners();
      }
    });

    notifyListeners();
  }

  void selectCell(int row, int col) {
    if (isGameOver) return;
    
    // Deselect all
    for (var r in board) {
      for (var cell in r) {
        cell.isSelected = false;
      }
    }
    
    board[row][col].isSelected = true;
    selectedCell = board[row][col];
    notifyListeners();
  }

  void inputNumber(int number) {
    if (isGameOver || selectedCell == null || selectedCell!.isFixed) return;

    int row = selectedCell!.row;
    int col = selectedCell!.col;
    int correctValue = _generator.solution[row][col];

    if (number == correctValue) {
      board[row][col].value = number;
      board[row][col].isError = false;
      _checkWinCondition();
    } else {
      board[row][col].value = number;
      board[row][col].isError = true;
      mistakes++;
      if (mistakes >= maxMistakes) {
        isGameOver = true;
        isGameWon = false;
        _timer?.cancel();
      }
    }
    notifyListeners();
  }

  void erase() {
    if (isGameOver || selectedCell == null || selectedCell!.isFixed) return;
    
    int row = selectedCell!.row;
    int col = selectedCell!.col;
    board[row][col].value = 0;
    board[row][col].isError = false;
    notifyListeners();
  }

  void _checkWinCondition() {
    bool win = true;
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        if (board[r][c].value != _generator.solution[r][c]) {
          win = false;
          break;
        }
      }
      if (!win) break;
    }

    if (win) {
      isGameOver = true;
      isGameWon = true;
      _timer?.cancel();
    }
  }

  String get formattedTime {
    int minutes = secondsElapsed ~/ 60;
    int seconds = secondsElapsed % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
