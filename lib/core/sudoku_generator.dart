import 'dart:math';

enum Difficulty { easy, medium, hard }

class SudokuGenerator {
  final Random _random = Random();
  late List<List<int>> _solution;
  late List<List<int>> _puzzle;

  SudokuGenerator() {
    _solution = List.generate(9, (_) => List.filled(9, 0));
    _puzzle = List.generate(9, (_) => List.filled(9, 0));
  }

  void generate(Difficulty difficulty) {
    _solution = List.generate(9, (_) => List.filled(9, 0));
    _fillDiagonal();
    _solveBoard(0, 0, _solution);
    
    _puzzle = _solution.map((row) => List<int>.from(row)).toList();
    _removeDigits(difficulty);
  }

  List<List<int>> get puzzle => _puzzle;
  List<List<int>> get solution => _solution;

  bool _fillDiagonal() {
    for (int i = 0; i < 9; i += 3) {
      _fillBox(i, i);
    }
    return true;
  }

  void _fillBox(int rowStart, int colStart) {
    int num;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        do {
          num = _random.nextInt(9) + 1;
        } while (!_isSafeInBox(rowStart, colStart, num));
        _solution[rowStart + i][colStart + j] = num;
      }
    }
  }

  bool _isSafeInBox(int rowStart, int colStart, int num) {
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (_solution[rowStart + i][colStart + j] == num) {
          return false;
        }
      }
    }
    return true;
  }

  bool _isSafe(int row, int col, int num, List<List<int>> board) {
    for (int d = 0; d < 9; d++) {
      if (board[row][d] == num) return false;
      if (board[d][col] == num) return false;
    }
    int startRow = row - row % 3;
    int startCol = col - col % 3;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i + startRow][j + startCol] == num) return false;
      }
    }
    return true;
  }

  bool _solveBoard(int row, int col, List<List<int>> board) {
    if (col == 9) {
      col = 0;
      row++;
      if (row == 9) return true;
    }
    if (board[row][col] != 0) return _solveBoard(row, col + 1, board);

    List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9];
    numbers.shuffle(_random);

    for (int num in numbers) {
      if (_isSafe(row, col, num, board)) {
        board[row][col] = num;
        if (_solveBoard(row, col + 1, board)) return true;
        board[row][col] = 0;
      }
    }
    return false;
  }

  void _removeDigits(Difficulty difficulty) {
    int count;
    switch (difficulty) {
      case Difficulty.easy:
        count = 35; // Number of empty cells
        break;
      case Difficulty.medium:
        count = 45;
        break;
      case Difficulty.hard:
        count = 55;
        break;
    }

    while (count > 0) {
      int cellId = _random.nextInt(81);
      int row = cellId ~/ 9;
      int col = cellId % 9;

      if (_puzzle[row][col] != 0) {
        _puzzle[row][col] = 0;
        count--;
      }
    }
  }
}
