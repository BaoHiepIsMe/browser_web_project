import 'package:flutter/material.dart';

class RequestDesktopWebsite extends StatefulWidget {
  const RequestDesktopWebsite({super.key});

  @override
  _RequestDesktopWebsiteState createState() => _RequestDesktopWebsiteState();
}

class _RequestDesktopWebsiteState extends State<RequestDesktopWebsite> {
  bool restoreTabs = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.desktop_mac_outlined,
                        color: Colors.blue,
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Request Desktop Website',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    Switch(
                      value: restoreTabs,
                      onChanged: (val) {
                        setState(() => restoreTabs = val);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Video websites like YouTube usually work better in desktop mode in terms of Picture in Picture and playing music with device locked. However, not all websites work the same way, you may try turning on and off this switch to get the best results.',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
