import 'package:flutter/material.dart';

class OtherSettings extends StatelessWidget {
  const OtherSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            //Version
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17),
                          child: Icon(
                            Icons.gavel_rounded,
                            size: 20,
                            color: Colors.blue,
                          ),
                        ),
                        Text(
                          "Version",
                          style: TextStyle(fontSize: 20, color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: Text("3.2 (18)"),
                  ),
                ],
              ),
            ),
            Divider(height: 1, indent: 56),

            //Support Code
            SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17),
                          child: Icon(
                            Icons.qr_code,
                            size: 20,
                            color: Colors.blue,
                          ),
                        ),
                        Text(
                          "Suppore Code",
                          style: TextStyle(fontSize: 20, color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: Text("a7f0bccb"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
