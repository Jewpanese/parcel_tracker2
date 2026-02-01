import 'package:flutter/material.dart';

class FifthPage extends StatelessWidget {
  const FifthPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.blue[100],
        appBar: AppBar(
          centerTitle: true,
          title: Text('Settings'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text('FIFTH PAGE'),
        ));
  }
}
