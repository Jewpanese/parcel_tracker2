import 'package:flutter/material.dart';
import 'package:parcel_tracker2/secondscreen.dart';

class ExtraTrip extends StatefulWidget {
  @override
  State<ExtraTrip> createState() => _ExtraTripState();
}

class _ExtraTripState extends State<ExtraTrip> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {},
        ),
        title: Text("Extra Trip"),
        actions: <Widget>[
          IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                //
              })
        ],
      ),
      body: Center(
        child: ElevatedButton(
            child: Text(
              'ExtraTrip Fields',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondScreen(),
                  ));
            }),
      ),
    );
  }
}
