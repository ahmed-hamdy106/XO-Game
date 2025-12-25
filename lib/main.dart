import 'package:flutter/material.dart';
import 'package:xogame/splash_screen.dart';
import 'game_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        primarySwatch: Colors.blue,
      ),
      routes: {
        SplashScreen.routeName: (_) => SplashScreen(),
        GameScreen.routeName : (_) => GameScreen(),
      },
      initialRoute: SplashScreen.routeName,
      // home:  GameScreen(),

    );
  }
}
// import 'dart:io';
// import 'dart:math';
//
// void main() {
//   List<List<String>> board = [
//     [' ', ' ', ' '],
//     [' ', ' ', ' '],
//     [' ', ' ', ' ']
//   ];
//
//   printBoard(board);
//
//   while (true) {
//     playerMove(board, 'X');
//     if (isGameOver(board)) break;
//
//     printBoard(board);
//
//     computerMove(board, 'O');
//     if (isGameOver(board)) break;
//
//     printBoard(board);
//   }
// }
//
// void printBoard(List<List<String>> board) {
//   print("-------------");
//   for (int i = 0; i < 3; i++) {
//     stdout.write("| ");
//     for (int j = 0; j < 3; j++) {
//       stdout.write('${board[i][j]} | ');
//     }
//     print('');
//     print("-------------");
//   }
// }
//
// void playerMove(List<List<String>> board, String player) {
//   int row, col;
//
//   while (true) {
//     stdout.write("Enter row (1-3) and column (1-3) for $player (e.g., 2 3): ");
//     List<int> move = stdin.readLineSync()!.split(' ').map((e) => int.parse(e) - 1).toList();
//     row = move[0];
//     col = move[1];
//
//     if (isValidMove(board, row, col)) {
//       board[row][col] = player;
//       break;
//     } else {
//       print("Invalid move. Try again.");
//     }
//   }
// }
//
// void computerMove(List<List<String>> board, String player) {
//   List<int> bestMove = minimax(board, player);
//   board[bestMove[0]][bestMove[1]] = player;
// }
//
// bool isValidMove(List<List<String>> board, int row, int col) {
//   return row >= 0 && row < 3 && col >= 0 && col < 3 && board[row][col] == ' ';
// }
//
// bool isGameOver(List<List<String>> board) {
//   if (checkWin(board, 'X')) {
//     printBoard(board);
//     print("Player X wins!");
//     return true;
//   } else if (checkWin(board, 'O')) {
//     printBoard(board);
//     print("Player O wins!");
//     return true;
//   } else if (isBoardFull(board)) {
//     printBoard(board);
//     print("It's a draw!");
//     return true;
//   }
//
//   return false;
// }
//
// bool isBoardFull(List<List<String>> board) {
//   for (int i = 0; i < 3; i++) {
//     for (int j = 0; j < 3; j++) {
//       if (board[i][j] == ' ') {
//         return false;
//       }
//     }
//   }
//   return true;
// }
//
// bool checkWin(List<List<String>> board, String player) {
//   // Check rows and columns
//   for (int i = 0; i < 3; i++) {
//     if ((board[i][0] == player && board[i][1] == player && board[i][2] == player) ||
//         (board[0][i] == player && board[1][i] == player && board[2][i] == player)) {
//       return true;
//     }
//   }
//
//   // Check diagonals
//   return (board[0][0] == player && board[1][1] == player && board[2][2] == player) ||
//       (board[0][2] == player && board[1][1] == player && board[2][0] == player);
// }
//
// List<int> minimax(List<List<String>> board, String player) {
//   List<int> result = [-1, -1, -1000];
//
//   for (int i = 0; i < 3; i++) {
//     for (int j = 0; j < 3; j++) {
//       if (board[i][j] == ' ') {
//         board[i][j] = player;
//         int score = minimaxHelper(board, player, false);
//         board[i][j] = ' '; // Undo the move
//
//         if (score > result[2]) {
//           result[0] = i;
//           result[1] = j;
//           result[2] = score;
//         }
//       }
//     }
//   }
//
//   return result;
// }
//
// int minimaxHelper(List<List<String>> board, String player, bool isMaximizing) {
//   if (isGameOver(board)) {
//     if (checkWin(board, 'X')) {
//       return -1;
//     } else if (checkWin(board, 'O')) {
//       return 1;
//     } else {
//       return 0; // Draw
//     }
//   }
//
//   if (isMaximizing) {
//     int maxEval = -1000;
//     for (int i = 0; i < 3; i++) {
//       for (int j = 0; j < 3; j++) {
//         if (board[i][j] == ' ') {
//           board[i][j] = player;
//           int eval = minimaxHelper(board, player, false);
//           board[i][j] = ' '; // Undo the move
//           maxEval = max(maxEval, eval);
//         }
//       }
//     }
//     return maxEval;
//   } else {
//     int minEval = 1000;
//     for (int i = 0; i < 3; i++) {
//       for (int j = 0; j < 3; j++) {
//         if (board[i][j] == ' ') {
//           board[i][j] = (player == 'X') ? 'O' : 'X';
//           int eval = minimaxHelper(board, player, true);
//           board[i][j] = ' '; // Undo the move
//           minEval = min(minEval, eval);
//         }
//       }
//     }
//     return minEval;
//   }
// }
