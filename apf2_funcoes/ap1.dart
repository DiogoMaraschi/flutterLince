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

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() {
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mosaico')),

      body: Center(
        child: Container(
          width: 250,
          height: 280,
          color: Colors.grey.shade900,

          child: Column(
            children: [
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 50, height: 50, color: Colors.red),
                  SizedBox(width: 8),
                  Container(width: 50, height: 50, color: Colors.green),
                  SizedBox(width: 8),
                  Container(width: 50, height: 50, color: Colors.blue),
                ],
              ),

              SizedBox(height: 8),

              Container(
                color: Colors.yellow,
                padding: const EdgeInsets.all(8),

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 50, height: 100, color: Colors.purple),
                    SizedBox(width: 8),
                    Container(width: 50, height: 100, color: Colors.cyan),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Container(width: 50, height: 50, color: Colors.purple),
                        SizedBox(height: 8),
                        Container(width: 50, height: 50, color: Colors.cyan),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 8),

              Container(
                width: 100,
                height: 70,
                color: Colors.grey,

                child: Center(
                  child: Container(width: 50, height: 50, color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
