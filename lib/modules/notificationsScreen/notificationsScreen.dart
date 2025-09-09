import 'package:flutter/material.dart';

import '../../models/drawer.dart';

class notificationsScreen extends StatefulWidget {

  @override
  State<notificationsScreen> createState() => _notificationsScreenState();
}

class _notificationsScreenState extends State<notificationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerScence(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions:
        [
          Padding(
            padding: const EdgeInsets.only(
              right:25 , top: 3,
            ),
            child: Text(
              'الإشعارات',
              style: TextStyle(
                fontFamily: 'Scheherazade_New',
                fontSize: 23,
              ),
            ),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20) , bottomRight: Radius.circular(20)),
            gradient: LinearGradient(
              colors: [Color(0xffC8C6C6) , Color(0xff4B6587)],
            ),
          ),
        ),
        elevation: 0.0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Other widgets and content here

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: EdgeInsets.all(16),
                color: Colors.grey,
                child: Text(
                  'Non-Moving Text',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
