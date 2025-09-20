import 'package:flutter/material.dart';

class AllowPopUps extends StatefulWidget {
  const AllowPopUps({super.key});

  @override
  _AllowPopUpsState createState() => _AllowPopUpsState();
}

class _AllowPopUpsState extends State<AllowPopUps> {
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
                        Icons.horizontal_split_outlined,
                        color: Colors.blue,
                        size: 20,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Allow Pop-ups',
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
              'Requires app restart to take effect',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
