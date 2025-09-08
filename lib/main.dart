import 'package:flutter/material.dart';

void main() {
  runApp(MeasureConverterApp());
}

class MeasureConverterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Measures Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ConverterHomePage(),
    );
  }
}

class ConverterHomePage extends StatefulWidget {
  @override
  _ConverterHomePageState createState() => _ConverterHomePageState();
}

class _ConverterHomePageState extends State<ConverterHomePage> {
  // Controllers and variables
  final TextEditingController _valueController = TextEditingController();
  String _fromUnit = 'Meters';
  String _toUnit = 'Feet';
  String _result = '';

  // Supported units
  final List<String> units = [
    'Meters',
    'Kilometers',
    'Feet',
    'Miles',
    'Kilograms',
    'Pounds'
  ];

  // Conversion logic
  void convert() {
    double input = double.tryParse(_valueController.text) ?? 0;
    double output = input;

    // Distance conversions
    if (_fromUnit == 'Meters' && _toUnit == 'Feet') output = input * 3.28084;
    if (_fromUnit == 'Feet' && _toUnit == 'Meters') output = input / 3.28084;
    if (_fromUnit == 'Kilometers' && _toUnit == 'Miles') output = input * 0.621371;
    if (_fromUnit == 'Miles' && _toUnit == 'Kilometers') output = input / 0.621371;

    // Weight conversions
    if (_fromUnit == 'Kilograms' && _toUnit == 'Pounds') output = input * 2.20462;
    if (_fromUnit == 'Pounds' && _toUnit == 'Kilograms') output = input / 2.20462;

    // Same unit
    if (_fromUnit == _toUnit) output = input;

    setState(() {
      _result = output.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Measures Converter'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Value',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _valueController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter value',
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<String>(
                  value: _fromUnit,
                  items: units.map((unit) {
                    return DropdownMenuItem(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _fromUnit = value!;
                    });
                  },
                ),
                Text('TO', style: TextStyle(fontSize: 16)),
                DropdownButton<String>(
                  value: _toUnit,
                  items: units.map((unit) {
                    return DropdownMenuItem(
                      value: unit,
                      child: Text(unit),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _toUnit = value!;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: convert,
              child: Text('Convert'),
            ),
            SizedBox(height: 20),
            Text(
              'Result: $_result',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

