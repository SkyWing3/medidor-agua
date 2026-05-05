import 'package:flutter/material.dart';

class ColumnsScreen extends StatelessWidget {
  const ColumnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Columns Screen"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Container(
        color: Colors.green,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: [
            Text('C', style: TextStyle(fontSize: 42)),
            Text('C', style: TextStyle(fontSize: 42)),
            Text('U.E. RAFAEL', style: TextStyle(fontSize: 42)),
            SizedBox(height: 62),
            Text('C', style: TextStyle(fontSize: 42)),
            Text('C', style: TextStyle(fontSize: 42)),
          ],
        ),
      ),
    );
  }
}
