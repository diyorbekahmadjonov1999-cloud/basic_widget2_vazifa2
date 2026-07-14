import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hisoblagich',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:  CounterScreen(),
    );
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int _counter = 0;


  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }


  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Hisoblagich'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
             Text(
              'Joriy qiymat:',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
             SizedBox(height: 10),

            Text(
              '$_counter',
              style:  TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
             SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: _decrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child:  Text('Kamaytirish (-)', style: TextStyle(fontSize: 16)),
                ),
                 SizedBox(width: 20),

                ElevatedButton(
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding:  EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child:  Text('Oshirish (+)', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}