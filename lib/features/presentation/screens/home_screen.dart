import 'package:browser_web_project/features/presentation/widgets/my_web_view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _sreach = TextEditingController();

   void _sreachOnTap() {
      final query = _sreach.text.trim();

      String finalUrl;

      // Nếu bắt đầu bằng http:// hoặc https:// thì dùng trực tiếp
      if (query.startsWith('http://') || query.startsWith('https://')) {
        finalUrl = query;
      }
      // Nếu là dạng domain (chatgpt.com, www.facebook.com, abc.co.uk...)
      else if (RegExp(r'^[a-zA-Z0-9\-\.]+\.[a-z]{2,}$').hasMatch(query)) {
        finalUrl = 'https://$query'; // Khuyến nghị dùng HTTPS
      }
      // Còn lại thì là tìm kiếm Google
      else {
        finalUrl = 'https://www.google.com/search?q=$query';
      }

      // Điều hướng sang WebView
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MyWebView(url: finalUrl),
        ),
      );
    }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Web Browser"),
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0),
        child: Column(
          children: [
            SizedBox(height: 50,),
            Image.asset("images/th.jpg",scale: 2.5,),
            SizedBox(height: 50,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _sreach,
              decoration: InputDecoration(
                hintText: "Enter Url or Search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                suffixIcon: Icon(Icons.search),
              ),
            ),),
            SizedBox(height: 30,),
            InkWell(
              onTap: _sreachOnTap,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10,horizontal: 40),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "GO",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
}

