import 'package:flutter/material.dart';

class RestoreTabsTile extends StatefulWidget {
  const RestoreTabsTile({super.key});

  @override
  _RestoreTabsTileState createState() => _RestoreTabsTileState();
}

class _RestoreTabsTileState extends State<RestoreTabsTile> {
  bool restoreTabs = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 25),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.grid_view,
                        color: Colors.blue,
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Restore Tabs on Start-up',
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
              'Automatically saves all open tabs, and restores them at app start-up.',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
