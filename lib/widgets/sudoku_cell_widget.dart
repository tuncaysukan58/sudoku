import 'package:flutter/material.dart';
import '../models/sudoku_cell.dart';

class SudokuCellWidget extends StatelessWidget {
  final SudokuCell cell;
  final SudokuCell? selectedCell;
  final VoidCallback onTap;

  const SudokuCellWidget({
    super.key,
    required this.cell,
    this.selectedCell,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color borderColor = isDark ? Colors.white24 : Colors.black26;
    Color thickBorderColor = isDark ? Colors.white54 : Colors.black87;

    Border border = Border(
      right: cell.col == 8 
          ? BorderSide.none 
          : BorderSide(
              color: (cell.col % 3 == 2) ? thickBorderColor : borderColor, 
              width: (cell.col % 3 == 2) ? 2.0 : 0.5
            ),
      bottom: cell.row == 8 
          ? BorderSide.none 
          : BorderSide(
              color: (cell.row % 3 == 2) ? thickBorderColor : borderColor, 
              width: (cell.row % 3 == 2) ? 2.0 : 0.5
            ),
    );

    int boxRow = cell.row ~/ 3;
    int boxCol = cell.col ~/ 3;
    bool isShadedBox = (boxRow + boxCol) % 2 == 1;

    bool isRelated = false;
    if (selectedCell != null) {
      if (cell.row == selectedCell!.row || cell.col == selectedCell!.col) {
        isRelated = true;
      } else if (boxRow == (selectedCell!.row ~/ 3) && boxCol == (selectedCell!.col ~/ 3)) {
        isRelated = true;
      }
    }

    Color bgColor;
    if (isDark) {
      bgColor = isShadedBox ? const Color(0xFF1E1E1E) : const Color(0xFF121212);
    } else {
      bgColor = isShadedBox ? Colors.grey.shade100 : Colors.white;
    }

    if (cell.isSelected) {
      bgColor = isDark ? Colors.blue.withValues(alpha: 0.5) : Colors.blue.shade200;
    } else if (isRelated) {
      bgColor = isDark ? Colors.blue.withValues(alpha: 0.15) : Colors.blue.shade50;
    } else if (cell.isError) {
      bgColor = isDark ? Colors.red.withValues(alpha: 0.4) : Colors.red.shade100;
    }

    Color textColor = isDark ? Colors.white : Colors.black87;
    if (cell.isError) {
      textColor = isDark ? Colors.redAccent : Colors.red.shade700;
    } else if (!cell.isFixed && cell.value != 0) {
      textColor = isDark ? Colors.lightBlueAccent : Colors.blue.shade700;
    } else if (cell.isFixed) {
      textColor = isDark ? Colors.white : Colors.black;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          border: border,
        ),
        child: Center(
          child: cell.value == 0
              ? null
              : Text(
                  '${cell.value}',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: cell.isFixed ? FontWeight.w800 : FontWeight.w500,
                    color: textColor,
                  ),
                ),
        ),
      ),
    );
  }
}
