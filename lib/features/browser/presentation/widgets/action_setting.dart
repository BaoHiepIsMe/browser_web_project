import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showOptionSetting(BuildContext context) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return Material( // Để dùng widget Material bên trong
        child: SafeArea(
          top: false, // Không đè lên status bar
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Thanh tiêu đề cố định
              Container(
                color: Colors.grey[200],
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Center(
                      child: Text(
                      "Setting",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, size: 24),
                    ),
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
                          Center(child: 
                            Text("Upgrade to unlock multiple tabs, ad removal and themes.",
                            style: TextStyle(color: Colors.grey,fontSize: 12),),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
