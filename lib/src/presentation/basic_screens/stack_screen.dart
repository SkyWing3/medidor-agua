import 'package:flutter/material.dart';

class StackScreen extends StatelessWidget {
  const StackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stack Screen"), centerTitle: true),
      body: Container(
        color: Colors.green,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text('COL', style: TextStyle(fontSize: 42)),
            FlutterLogo(size: 130),
            Icon(Icons.people),
            FloatingActionButton(onPressed: null),
          ],
        ),
      ),
    );
  }
}
