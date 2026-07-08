import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mosaico')),
      body: Center(
        child: Container(
          color: Colors.blueGrey.shade900,
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              bloco(
                corFundo: Colors.grey,
                cores: [Colors.red, Colors.green, Colors.blue],
              ),

              SizedBox(width: 16),

              bloco(
                corFundo: Colors.black,
                cores: [Colors.cyan, Colors.purple, Colors.yellow],
              ),

              SizedBox(width: 16),

              bloco(
                corFundo: Colors.transparent,
                cores: [Colors.red, Colors.yellow, Colors.blue],
              ),

              SizedBox(width: 16),

              bloco(
                corFundo: Colors.white,
                cores: [
                  Colors.deepPurple,
                  Colors.orange,
                  Colors.yellow,
                  Colors.lightGreenAccent,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bloco({required Color corFundo, required List<Color> cores}) {
    return Container(
      width: 100,
      height: 100,
      color: corFundo,
      child: Stack(
        children: [
          Positioned(
            top: 8,
            left: 8,
            child: Container(width: 50, height: 50, color: cores[0]),
          ),

          Positioned(
            top: 16,
            left: 16,
            child: Container(width: 50, height: 50, color: cores[1]),
          ),

          Positioned(
            top: 24,
            left: 24,
            child: Container(width: 50, height: 50, color: cores[2]),
          ),

          if (cores.length > 3)
            Positioned(
              top: 32,
              left: 32,
              child: Container(width: 50, height: 50, color: cores[3]),
            ),
        ],
      ),
    );
  }
}
