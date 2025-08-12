import 'package:flutter/material.dart';

class Themes extends StatelessWidget {
  const Themes({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        Container(
          child: Row(
            children: [
              Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.palette,size: 20,color: Colors.white,),),
          Text("Themes",
          style: TextStyle(
            fontSize: 20,
            color:Colors.white
          ),),
            ],
          ),
        ),
        Padding(
              padding:EdgeInsets.only(right: 10),
              child: Icon(Icons.chevron_right,color: Colors.grey,) )
        ],
      ),
    ),
    Padding(padding: EdgeInsets.symmetric(horizontal: 10),
    child: 
      Text("Choose the main interface color you like.",
      style: TextStyle(color: Colors.grey[600],),),
    ),

        ],
      ));
  }
}