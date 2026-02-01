import 'package:flutter/material.dart';

class FirstPage extends StatefulWidget {
  FirstPage({Key? key}) : super(key: key);

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  DateTime _dateTime = new DateTime(2023);
  TimeOfDay time = new TimeOfDay(hour: 12, minute: 30);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        centerTitle: true,
        title: Text('Extra Trip'),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        children: [
          ExpansionTile(
            title: Text("HCR"),
            children: [
              ListTile(title: Text('805C0')),
              ListTile(title: Text('805A8')),
              ListTile(title: Text('800N8')),
            ],
          ),
          SizedBox(height: 20),
          ExpansionTile(
            title: Text("Contractor"),
            children: [
              ListTile(title: Text('MMS')),
              ListTile(title: Text('10 Roads')),
              ListTile(title: Text('AJR')),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      '${_dateTime.month}-${_dateTime.day}-${_dateTime.year}',
                      style: const TextStyle(fontSize: 30),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () async {
                    DateTime? _newDate = await showDatePicker(
                      context: context,
                      initialDate: _dateTime,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(3000),
                    );
                    if (_newDate != null) {
                      setState(() {
                        _dateTime = _newDate;
                      });
                    }
                  },
                  child: const Text('Get Date'),
                ),
                Text(
                  '${time.hour.toString()}:${time.minute.toString()}',
                  style: const TextStyle(fontSize: 30),
                ),
                ElevatedButton(
                  onPressed: () async {
                    TimeOfDay? _newTime = await showTimePicker(
                      context: context,
                      initialTime: time,
                    );
                    if (_newTime != null) {
                      setState(() {
                        time = _newTime;
                      });
                    }
                  },
                  child: const Text('Get Time'),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Point of Origin:",
            style: TextStyle(
              fontSize: 20,
            ),
          ),
          SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.all(12),
            child: Row(
              children: [Icon(Icons.search), Text("Search")],
            ),
          ),
        ],
      ),
    );
  }
}

class MyScreen extends StatefulWidget {
  @override
  _MyScreenState createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  String _text = '';

  void _setText(String value) {
    setState(() {
      _text = value;
    });
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Text: $_text',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _textEditingController,
                decoration: InputDecoration(
                  labelText: 'Enter text',
                  hintText: "Notes",
                  border: OutlineInputBorder(),
                ),
                onChanged: _setText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
