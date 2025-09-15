import 'package:flutter/material.dart';

class UpgradeToPro extends StatelessWidget {
  const UpgradeToPro({super.key});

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
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: Icon(Icons.lock,size: 20,color: Colors.white,),),
                                Text("Upgrade to Pro",
                                style: TextStyle(
                                  fontSize: 20,
                                  color:Colors.white
                                ),)
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: 
                            Text("Upgrade to unlock multiple tabs, ad removal and themes.",
                            style: TextStyle(color: Colors.grey[600],)),
                          ),
                              ],
                            ));
  }
}