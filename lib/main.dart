import 'package:flutter/material.dart';
// hello github test
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      title: 'Stateful Widget',
      theme: ThemeData(primarySwatch: Colors.blue),
      // A widget that will be started on the application startup
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int _step = 1;
  final int _max = 100;
  String _message = '';

  TextEditingController _controller = TextEditingController();

  List<int> _history = [];

  void _increment() {
    setState(() {
      if (_counter + _step >= _max) {
        _counter = _max;
        _message = "Maximum limit reached!";
      } else {
        _counter += _step;
        _message = '';
      }

      _history.add(_counter);
    });
  }

  void _decrement() {
    setState(() {
      _counter -= _step;
      if (_counter < 0) _counter = 0;

      _history.add(_counter);
      _message = '';
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _history.add(_counter);
      _message = '';
    });
  }

  void _undo() {
    if (_history.isNotEmpty) {
      setState(() {
        _history.removeLast();

        if (_history.isNotEmpty) {
          _counter = _history.last;
        } else {
          _counter = 0;
        }
      });
    }
  }

  Color _getColor() {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Widget')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              padding: EdgeInsets.all(20),
              color: _getColor(),
              child: Text(
                '$_counter',
                style: TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),
          ),

          SizedBox(height: 10),

          Text(_message, style: TextStyle(color: Colors.red)),

          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "increment value",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                int? number = int.tryParse(value);
                setState(() {
                  _step = number ?? 1;
                });
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: _decrement, child: Text('-')),
              SizedBox(width: 10),
              ElevatedButton(onPressed: _increment, child: Text('+')),
              SizedBox(width: 10),
              ElevatedButton(onPressed: _reset, child: Text('Reset')),
              SizedBox(width: 10),
              ElevatedButton(onPressed: _undo, child: Text('Undo')),
            ],
          ),

          Slider(
            min: 0,
            max: _max.toDouble(),
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
          ),

          SizedBox(height: 20),

          Text(
            "History",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Container(
            height: 120,
            child: ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text("Value: ${_history[index]}"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
