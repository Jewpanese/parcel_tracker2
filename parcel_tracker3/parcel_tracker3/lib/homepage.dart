import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:parcel_tracker3/pages/extra_trip.dart';
import 'package:parcel_tracker3/pages/fifth_page.dart';
import 'package:parcel_tracker3/pages/first_page.dart';
import 'package:parcel_tracker3/pages/fourth_page.dart';
import 'package:parcel_tracker3/pages/DateTime.dart';
import 'package:parcel_tracker3/pages/google_map.dart';
import 'package:parcel_tracker3/pages/order_tracking_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.blue,
          child: ListView(
            children: [
              DrawerHeader(
                  child: Center(
                      child: Text(
                'LOGO',
                style: TextStyle(fontSize: 35),
              ))),
              ListTile(
                leading: Icon(Icons.gas_meter),
                title: Text(
                  'Extra Trip',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => FirstPage()));
                },
              ),
              ListTile(
                leading: Icon(Icons.punch_clock),
                title: Text(
                  'Date Time',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => TimeAndDate()));
                },
              ),
              ListTile(
                leading: Icon(Icons.money),
                title: Text(
                  'Fuel',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => ExtraTrip()));
                },
              ),
              ListTile(
                leading: Icon(Icons.fire_truck),
                title: Text(
                  'DVIR',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => FourthPage()));
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text(
                  'Order Tracking Page',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => GoogleMap(
                        initialCameraPosition:
                            CameraPosition(target: currentLocation),
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.punch_clock),
                title: Text(
                  'Date Time',
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => FirstPage()));
                },
              ),
            ],
          ),
        ),
      ),
      endDrawer: Drawer(),
    );
  }
}
