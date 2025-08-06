import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showOptionSetting(BuildContext context) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return Material( // Để dùng widget Material bên trong
        child: SafeArea(
          top: false, // Không đè lên status bar
          child:Container(
            color: Colors.grey[200],
            child:  Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Thanh tiêu đề cố định
              Container(
                color: Colors.grey[200],
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Stack(
                  children: <Widget> [
                    Center(child:  Text(
                    "Setting",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),),
                    Positioned(
                      right: 10,
                      child: GestureDetector( 
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, size: 24),
                    ),)
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      child: Column(
                        children: [
                          //Update to Pro
                          Padding(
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
                            style: TextStyle(color: const Color.fromARGB(255, 158, 148, 148),fontSize: 13,),),
                          ),
                              ],
                            )),
                          //Our Other Apps
                          Padding(padding: EdgeInsets.only(bottom: 30),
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
                          ),
                          //Themes
                          Padding(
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
                            style: TextStyle(color: const Color.fromARGB(255, 158, 148, 148),fontSize: 13,),),
                          ),
                         
                              ],
                            )),
 //App Icon
                           Padding(padding: EdgeInsets.only(bottom: 30),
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
                                  child: Icon(Icons.star,size: 20,color: Colors.black,),),
                                Text("App Icon",
                                style: TextStyle(
                                  fontSize: 20,
                                  color:Colors.black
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
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          )
        ),
      );
    },
  );
}
