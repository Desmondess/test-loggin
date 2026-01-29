import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() {
  runApp(MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:AppBar(title: const Text("Register"),
        backgroundColor: Color.fromARGB(255, 0, 100, 255),
      ),

      body: Column(
        children: [
          TextField(),
          TextField(),
          TextButton(onPressed: () async {
          
          }, child: const Text("Register")),
        ],
      ),
    );
  }
}