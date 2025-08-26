import 'package:flutter/material.dart';

class OurOtherApp extends StatelessWidget {
  const OurOtherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(bottom: 30),
                          child:  Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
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
                                  child: Icon(Icons.star,size: 20,color: Colors.red,),),
                                Text("Our Other Apps",
                                style: TextStyle(
                                  fontSize: 20,
                                  color:Colors.red
                                  ),
                                ),
                                  ],
                                 ),
                               ),
                                  Padding(
                                    padding:EdgeInsets.only(right: 10),
                                    child: Icon(Icons.chevron_right,color: Colors.grey,) )
                              ],
                            ),
                          ),
                          );
  }
}