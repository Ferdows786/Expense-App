import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Info page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ferdows Osmani', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,),),
            Text('Assignment 1'),
          ],
        ),
      ),
    );
  }
}