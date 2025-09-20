import 'package:flutter/material.dart';

class GameProvider extends ChangeNotifier {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';

  int xWins = 0;
  int oWins = 0;
  int draws = 0;

  int currentRound = 1;
  final int maxRounds = 5;

  void playMove(int index, BuildContext context) {
    if (board[index] == '' && !isGameOver()) {
      board[index] = currentPlayer;
      if (checkWinner(currentPlayer)) {
        if (currentPlayer == 'X') {
          xWins++;
        } else {
          oWins++;
        }
        _nextRound(context);
      } else if (!board.contains('')) {
        draws++;
        _nextRound(context);
      } else {
        currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
      }
      notifyListeners();
    }
  }

  bool checkWinner(String player) {
    List<List<int>> winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    return winPatterns
        .any((pattern) => pattern.every((index) => board[index] == player));
  }

  bool isGameOver() {
    return checkWinner('X') || checkWinner('O') || !board.contains('');
  }

  void _nextRound(BuildContext context) {
    if (currentRound >= maxRounds) {
      Navigator.pushReplacementNamed(context, '/end');
    } else {
      currentRound++;
      resetBoard();
    }
  }

  void resetBoard() {
    board = List.filled(9, '');
    currentPlayer = 'X';
    notifyListeners();
  }

  String finalWinner() {
    if (xWins > oWins) return "X Wins the Game!";
    if (oWins > xWins) return "O Wins the Game!";
    return "It's a Draw!";
  }

  void resetGame() {
    xWins = 0;
    oWins = 0;
    draws = 0;
    currentRound = 1;
    resetBoard();
  }
}
