import 'package:flutter/material.dart';

class RowScreen extends StatelessWidget {
  const RowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Row Screen"), centerTitle: true),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 34),
        margin: EdgeInsets.all(64),
        color: Colors.green,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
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
