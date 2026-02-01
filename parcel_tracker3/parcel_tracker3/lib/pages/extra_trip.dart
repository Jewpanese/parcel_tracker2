import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'DateTime.dart';

class ExtraTrip extends StatefulWidget {
  const ExtraTrip({Key? key}) : super(key: key);

  @override
  State<ExtraTrip> createState() => _ExtraTripState();
}

class _ExtraTripState extends State<ExtraTrip> {
  List images = [
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
    '805C0.jpg',
  ];
  List text = [
    'Date',
    'Route',
    'Route',
    'Route',
    'Route',
    'Route',
    'Route',
    'Route',
    'Route',
    'Route',
  ];

  var _value = "-1";
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blue[100],
        appBar: AppBar(
          centerTitle: true,
          title: Text('Extra Trip'),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            TimeAndDate(),
            Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: DropdownButtonFormField(
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10))),
                      value: _value,
                      items: [
                        DropdownMenuItem(
                          child: Text("Select Route"),
                          value: "-1",
                        ),
                        DropdownMenuItem(
                          child: Text("800N8"),
                          value: "1",
                        ),
                        DropdownMenuItem(
                          child: Text("805C0"),
                          value: "2",
                        ),
                        DropdownMenuItem(
                          child: Text("805A8"),
                          value: "3",
                        ),
                        DropdownMenuItem(
                          child: Text("806A6"),
                          value: "4",
                        ),
                      ],
                      onChanged: (v) {},
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 15.0),
                  child: SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      separatorBuilder: (BuildContext context, int index) {
                        return const SizedBox(
                          width: 15,
                        );
                      },
                      itemCount: images.length,
                      itemBuilder: ((context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/${images[index]}',
                                  height: 38,
                                  width: 30,
                                ),
                                const SizedBox(
                                  width: 10.0,
                                ),
                                Text(
                                  text[index],
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: ListView.separated(
                      separatorBuilder: (BuildContext context, int index) {
                        return const SizedBox(
                          height: 25,
                        );
                      },
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/${images[index]}',
                                  height: 30,
                                  width: 30,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  text[index],
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String selectRoute = "";

  final routesSelected = TextEditingController();

  List<String> routes = [
    "805C0",
    "805A8",
    "800N8",
    "806A6",
  ];
}
