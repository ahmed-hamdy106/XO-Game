
import 'package:flutter/material.dart';

class XoButtom extends StatelessWidget{
  TextStyle PlayerNameStyle = TextStyle(fontSize: 24,fontWeight: FontWeight.bold);
  String symbol;
  Function onClick;
  int index;
  XoButtom(this.symbol,this.onClick,this.index);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const  EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: (){
            onClick(index);
          }, child: Text("$symbol",style: PlayerNameStyle,),),

      ),
    );
  }

}