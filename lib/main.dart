import 'package:flutter/material.dart';

void main() {
  runApp(TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int button = 0;
  int button2 = 0;
  int button3 = 0;

  void incrementCounter(String type) {
    setState(() {
      if (type == 'subhan') {
        button++;
        if (button > 33) button = 0;
      } else if (type == 'hamd') {
        button2++;
        if (button2 > 33) button2 = 0;
      } else if (type == 'akbar') {
        button3++;
        if (button3 > 33) button3 = 0;
      }
    });
  }

  Widget buildButton(String text, int count, VoidCallback onPressed) {
    return Card(
      color: Colors.teal.shade100,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        ),
        onPressed: onPressed,
        child: Column(
          children: [
            Text(text, style: TextStyle(fontSize: 22, color: Colors.black)),
            SizedBox(height: 8),
            Text(
              '$count / 33',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('مسبحة الكترونية '),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildButton('سبحان الله', button, () => incrementCounter('subhan')),
            buildButton('الحمد لله', button2, () => incrementCounter('hamd')),
            buildButton('الله أكبر', button3, () => incrementCounter('akbar')),
          ],
        ),
      ),
    );
  }
}
