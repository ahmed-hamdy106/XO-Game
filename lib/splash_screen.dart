import 'package:flutter/material.dart';
import 'package:xogame/game_screen.dart';

class SplashScreen extends StatelessWidget {
  static String routeName = "splash";
  TextStyle StartGameStyle = TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.black);
  String Player1Name = "";
  String Player2Name = "";
  //const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Start Game",style:StartGameStyle, ),
        backgroundColor: Colors.amber,),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(

          children: [
            Padding(
              padding: EdgeInsets.all(7),
              child: TextField(
                decoration:  InputDecoration(
                    hintText: "Player 1",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),)
                ),
                onChanged: (text){
                  Player1Name =text;
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(7),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Player 2",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),)

                ),
                onChanged: (text){
                  Player2Name =text;
                },
              ),
            ),
            Spacer(),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, GameScreen.routeName,arguments:GameBoradArgs(Player1Name,Player2Name),

              );
            }, child: Text("Start",))
          ],
        ),
      ),
    );
  }
}
 class GameBoradArgs{
  String Player1;
  String Player2;
  GameBoradArgs(this.Player1, this.Player2);
}
