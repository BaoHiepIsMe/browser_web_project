import 'package:flutter/material.dart';

class Home_Book_History extends StatelessWidget {
  const Home_Book_History({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(bottom: 25),
                        child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:  Column(
                          children: [
                            ListTile(
                        leading: Icon(Icons.home, color: Colors.blue),
                        title: Text('Home Page'),
                        subtitle: Text('https://m.facebook.com/?locale=vi_VN'),
                      ),
                      Divider(height: 1,indent: 56),

                      // Bookmarks
                      ListTile(
                        leading: Icon(Icons.book, color: Colors.blue),
                        title: Text('Bookmarks'),
                        subtitle: Text('0 bookmarks'),
                        trailing: Icon(Icons.chevron_right),
                        onTap: () {}, // Bấm vào để chuyển trang
                      ),

                      Divider(height: 1,indent: 56),

                      // History
                      ListTile(
                        leading: Icon(Icons.history, color: Colors.blue),
                        title: Text('History'),
                        subtitle: Text('2 history items'),
                        trailing: Icon(Icons.chevron_right),
                        onTap: () {},),
                          ],
                        )
                      ),);
  }
}