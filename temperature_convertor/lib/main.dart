import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversie de temperatură',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreenAccent),
      ),
      home: const MyHomePage(title: 'Conversie de temperatură'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum SourceDegree { celsius, fahrenheit, kelvin }

enum DestinationDegree { celsius, fahrenheit, kelvin }

class _MyHomePageState extends State<MyHomePage> {
  double input = 0.0;
  double output = 0.0;
  SourceDegree? _selectedSourceDegree;
  DestinationDegree? _selectedDestinationDegree;
  String result = '';

  String celsiusToFahrenheit(double temperature) {
    result = '${((temperature * 9 / 5) + 32).toStringAsFixed(2)} \u00B0F';
    return result;
  }

  String celsiusToKelvin(double temperature) {
    result = '${(temperature + 273.15).toStringAsFixed(2)} \u00B0K';
    return result;
  }

  String fahrenheitToCelsius(double temperature) {
    result = '${((temperature - 32) * 5 / 9).toStringAsFixed(2)} \u00B0C';
    return result;
  }

  String fahrenheitToKelvin(double temperature) {
    result =
        '${(((temperature - 32) * 5 / 9) + 273.15).toStringAsFixed(2)} \u00B0K';
    return result;
  }

  String kelvinToCelsius(double temperature) {
    result = '${(temperature - 273.15).toStringAsFixed(2)} \u00B0C';
    return result;
  }

  String kelvinToFahrenheit(double temperature) {
    result =
        '${(((temperature - 273.15) * 9 / 5) + 32).toStringAsFixed(2)} \u00B0F';
    return result;
  }

  String celsiusToCelsius(double temperature) {
    result = '${temperature.toStringAsFixed(2)} \u00B0C';
    return result;
  }

  String fahrenheitToFahrenheit(double temperature) {
    result = '${temperature.toStringAsFixed(2)} \u00B0F';
    return result;
  }

  String kelvinToKelvin(double temperature) {
    result = '${temperature.toStringAsFixed(2)} \u00B0K';
    return result;
  }

  String convertAll(double value) {
  return
    '\nCelsius: ${celsiusToCelsius(value)}\n'
    'Fahrenheit: ${celsiusToFahrenheit(value)}\n'
    'Kelvin: ${celsiusToKelvin(value)}';
}

  double convertTemperature(
    double value,
    SourceDegree? source,
    DestinationDegree? dest,
  ) {
    if (source == null && dest == null) {
    result = convertAll(value);
    return value;
  }
    if (source == SourceDegree.celsius) {
      switch (dest!) {
        case DestinationDegree.celsius:
          celsiusToCelsius(value);
        case DestinationDegree.fahrenheit:
          celsiusToFahrenheit(value);
        case DestinationDegree.kelvin:
          celsiusToKelvin(value);
      }
    } else if (source == SourceDegree.fahrenheit) {
      switch (dest!) {
        case DestinationDegree.celsius:
          fahrenheitToCelsius(value);
        case DestinationDegree.fahrenheit:
          fahrenheitToFahrenheit(value);
        case DestinationDegree.kelvin:
          fahrenheitToKelvin(value);
      }
    } else if (source == SourceDegree.kelvin) {
      switch (dest!) {
        case DestinationDegree.celsius:
          kelvinToCelsius(value);
        case DestinationDegree.fahrenheit:
          kelvinToFahrenheit(value);
        case DestinationDegree.kelvin:
          kelvinToKelvin(value);
      }
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              keyboardType: TextInputType.number,
              onChanged: (data) {
                try {
                  input = double.parse(data);
                } catch (e) {
                  input = 0.0;
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Introdu valoarea temperaturii',
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      Text(
                        'Sursă',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      RadioListTile<SourceDegree>(
                        title: Text('Celsius'),
                        value: SourceDegree.celsius,
                        groupValue: _selectedSourceDegree,
                        onChanged: (SourceDegree? value) {
                          setState(() {
                            _selectedSourceDegree = value!;
                          });
                        },
                      ),
                      RadioListTile<SourceDegree>(
                        title: Text('Fahrenheit'),
                        value: SourceDegree.fahrenheit,
                        groupValue: _selectedSourceDegree,
                        onChanged: (SourceDegree? value) {
                          setState(() {
                            _selectedSourceDegree = value!;
                          });
                        },
                      ),
                      RadioListTile<SourceDegree>(
                        title: Text('Kelvin'),
                        value: SourceDegree.kelvin,
                        groupValue: _selectedSourceDegree,
                        onChanged: (SourceDegree? value) {
                          setState(() {
                            _selectedSourceDegree = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      Text(
                        'Destinație',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      RadioListTile<DestinationDegree>(
                        title: Text('Celsius'),
                        value: DestinationDegree.celsius,
                        groupValue: _selectedDestinationDegree,
                        onChanged: (DestinationDegree? value) {
                          setState(() {
                            _selectedDestinationDegree = value!;
                          });
                        },
                      ),
                      RadioListTile<DestinationDegree>(
                        title: Text('Fahrenheit'),
                        value: DestinationDegree.fahrenheit,
                        groupValue: _selectedDestinationDegree,
                        onChanged: (DestinationDegree? value) {
                          setState(() {
                            _selectedDestinationDegree = value!;
                          });
                        },
                      ),
                      RadioListTile<DestinationDegree>(
                        title: Text('Kelvin'),
                        value: DestinationDegree.kelvin,
                        groupValue: _selectedDestinationDegree,
                        onChanged: (DestinationDegree? value) {
                          setState(() {
                            _selectedDestinationDegree = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  output = convertTemperature(
                    input,
                    _selectedSourceDegree,
                    _selectedDestinationDegree,
                  );
                });
              },
              child: Text('Convertește'),
            ),
            Text(
              'Rezultat: $result',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }
}
