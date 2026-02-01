import 'package:flutter/material.dart';

import 'my_drawer_header.dart';

// imported later
// https://encrypted-tbn0.gstatic.com/images?q=tbn%3AANd9GcT6Yc_N3xC9akfMD4yRs9kwCBKoaRrie9z-Rg&usqp=CAU
// https://assets2.lottiefiles.com/packages/lf20_t24tpvcu.json

void main() => runApp(MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    ));

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var currentPage = DrawerSelections.dashboard;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('MMS'),
      ),
      body: Container(
        child: Center(
          child: Text('Home Page'),
        ),
      ),
      drawer: Drawer(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                MyHeaderDrawer(),
                MyDrawerList(),
              ],
            ),
          ),
        ),
      ),
      //create list of data
    );
  }

  Widget MyDrawerList() {
    return Container(
      padding: EdgeInsets.only(
        top: 15,
      ),
      child: Column(
        // show the list menu drawer
        children: [
          menuItem(1, "Dashboard", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(2, "Contacts", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(3, "Events", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(4, "Notes", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(5, "Settings", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(6, "Notifications", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(7, "Privacy Policy", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
          menuItem(9, "Send Feedback", Icons.dashboard,
              currentPage == DrawerSelections.dashboard ? true : false),
        ],
      ),
    );
  }

  Widget menuItem(int id, String title, IconData icon, bool selected) {
    return Material(
      color: selected ? Colors.grey[300] : Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          setState(() {
            if (id == 1) {
              currentPage = DrawerSelections.dashboard;
            } else if (id == 2) {
              currentPage = DrawerSelections.contracts;
            } else if (id == 3) {
              currentPage = DrawerSelections.events;
            } else if (id == 4) {
              currentPage = DrawerSelections.notes;
            } else if (id == 4) {
              currentPage = DrawerSelections.settings;
            } else if (id == 6) {
              currentPage == DrawerSelections.notifications;
            } else if (id == 7) {
              currentPage == DrawerSelections.privacy_policy;
            } else if (id == 8) {
              currentPage == DrawerSelections.send_feedback;
            }
          });
        },
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              Expanded(
                child: Icon(
                  icon,
                  size: 20,
                  color: Colors.black,
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum DrawerSelections {
  dashboard,
  contracts,
  events,
  notes,
  settings,
  notifications,
  privacy_policy,
  send_feedback
}
