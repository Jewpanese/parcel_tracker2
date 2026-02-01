import 'package:flutter/material.dart';
import 'package:parcel_tracker2/extratrip.dart';

class NavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text('Ben'),
            accountEmail: Text('ben@email.com'),
            currentAccountPicture: CircleAvatar(
              child: ClipOval(
                child: Image.network(
                    "https://w7.pngwing.com/pngs/895/199/png-transparent-spider-man-heroes-download-with-transparent-background-free-thumbnail.png",
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover),
              ),
            ),
            decoration: BoxDecoration(
              color: Colors.blue,
              image: DecorationImage(
                image: NetworkImage(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn%3AANd9GcT6Yc_N3xC9akfMD4yRs9kwCBKoaRrie9z-Rg&usqp=CAU',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text('Favorites'),
            onTap: () => null,
          ),
          ListTile(
            leading: Icon(Icons.attach_money),
            title: Text('Extra Trip'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExtraTrip(),
                ),
              );
            },
            trailing: ClipOval(
              child: Container(
                  color: Colors.red,
                  width: 20,
                  height: 20,
                  child: Center(
                    child: Text('1',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        )),
                  )),
            ),
          ),
          ListTile(
            leading: Icon(Icons.local_gas_station),
            title: Text('Fuel'),
            onTap: () => null,
          ),
          ListTile(
            leading: Icon(Icons.punch_clock),
            title: Text('Hours'),
            onTap: () => null,
          ),
          ListTile(
            leading: Icon(Icons.local_shipping),
            title: Text('Truck Issues - DVIR'),
            onTap: () => null,
          ),
          ListTile(
            leading: Icon(Icons.assignment),
            title: Text('MMS Forms'),
            onTap: () => null,
          ),
        ],
      ),
    );
  }
}
