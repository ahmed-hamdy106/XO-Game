import 'dart:math';
import 'package:flutter/material.dart';
import 'package:xogame/splash_screen.dart';
import 'package:xogame/xo_bottom.dart';
import 'dart:async';

class GameScreen extends StatefulWidget {
  static String routeName = "game_screen";
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}
class _GameScreenState extends State<GameScreen> {
  List<String> board = [
    "", "", "",
    "", "", "",
    "", "", "",
  ];

  int counter = 0;
  TextStyle PlayerNameStyle = TextStyle(fontSize: 24,fontWeight: FontWeight.bold);
  int Player1Score = 0;
  int Player2Score =0;

  @override
  Widget build(BuildContext context) {
    GameBoradArgs args = ModalRoute.of(context)!.settings.arguments as GameBoradArgs;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Center(child: Text("X_O Game",style: PlayerNameStyle,)),
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("${args.Player1} :$Player1Score",style:PlayerNameStyle),
                Text("${args.Player2} :$Player2Score",style: PlayerNameStyle,),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                XoButtom(board[0],onButtomClick,0),
                XoButtom(board[1],onButtomClick,1),
                XoButtom(board[2],onButtomClick,2),
              ],),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                XoButtom(board[3],onButtomClick,3),
                XoButtom(board[4],onButtomClick,4),
                XoButtom(board[5],onButtomClick,5),
              ],),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                XoButtom(board[6],onButtomClick,6),
                XoButtom(board[7],onButtomClick,7),
                XoButtom(board[8],onButtomClick,8),
              ],),
          ),
        ],
      ),
    );
  }
  bool isAiTurn = true; // Add this flag

  void onButtomClick(int index) {
    if (board[index].isNotEmpty || !isAiTurn) return;

    // Human player's move
    String symbol = "o";
    board[index] = symbol;

    if (checkWinner(symbol)) {
      // Handle the winner
      if (symbol == "o") {
        Player1Score++;
      } else {
        Player2Score++;
      }
      resetBoard();
      return;
    }

    if (counter == 8) {
      // Handle the draw
      resetBoard();
      return;
    }

    // AI's move
    Timer(Duration(milliseconds: 500), () {
      int aiMove = getBestMove();
      if (aiMove == -1) {
        // Handle the case where the AI cannot find a valid move
        // You might want to handle this case differently based on your app's logic
        resetBoard();
        return;
      }
      board[aiMove] = "x";
      if (checkWinner("x")) {
        Player2Score++;
        resetBoard();
      }
      setState(() {});
      counter++;
      // Set the flag to false to allow the player's turn
      isAiTurn = true;
    });
  }

  int getBestMove() {
    int bestScore = -1000;
    int bestMove = -1;

    for (int i = 0; i < 9; i++) {
      if (board[i].isEmpty) {
        board[i] = "x";
        int score = minimax(board, 0, false);
        board[i] = "";
        if (score > bestScore) {
          bestScore = score;
          bestMove = i;
        }
      }
    }

    return bestMove;
  }


  void resetBoard(){
    board = [
      "", "", "",
      "", "", "",
      "", "", "",
    ];
    counter =0;
    setState(() {
      counter=0;
    });
  }
  int minimax(List<String> board, int depth, bool isMaximizing) {
    if (checkWinner("o")) {
      return -1;
    } else if (checkWinner("x")) {
      return 1;
    } else if (board.every((element) => element.isNotEmpty)) {
      return 0; // Draw
    }

    int bestScore = isMaximizing ? -1000 : 1000;

    for (int i = 0; i < 9; i++) {
      if (board[i].isEmpty) {
        board[i] = isMaximizing ? "x" : "o";
        int score = minimax(board, depth + 1, !isMaximizing);
        board[i] = "";

        if (isMaximizing) {
          bestScore = max(score, bestScore);
        } else {
          bestScore = min(score, bestScore);
        }
      }

    }

    return bestScore;

  }


  bool checkWinner(String symbol) {
    if(board[0] == symbol&& board[4] == symbol&& board[8] == symbol){
      return true;
    }
    if(board[2] == symbol&& board[4] == symbol&& board[6] == symbol){
      return true;
    }

    for (int i=0; i<9; i +=3){
      if(board[i] == symbol&& board[i+1] == symbol&& board[i+2] == symbol){
        return true;
      }
    }
    for (int i=0; i<3; i++){
      if(board[i] == symbol&& board[i+3] == symbol&& board[i+6] == symbol){
        return true;
      }
    }
    return false;

  }
}
