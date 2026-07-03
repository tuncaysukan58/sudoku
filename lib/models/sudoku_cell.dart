class SudokuCell {
  final int row;
  final int col;
  int value;
  bool isFixed;
  bool isError;
  bool isSelected;

  SudokuCell({
    required this.row,
    required this.col,
    this.value = 0,
    this.isFixed = false,
    this.isError = false,
    this.isSelected = false,
  });

  void clear() {
    if (!isFixed) {
      value = 0;
      isError = false;
    }
  }

  SudokuCell copyWith({
    int? value,
    bool? isFixed,
    bool? isError,
    bool? isSelected,
  }) {
    return SudokuCell(
      row: row,
      col: col,
      value: value ?? this.value,
      isFixed: isFixed ?? this.isFixed,
      isError: isError ?? this.isError,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
