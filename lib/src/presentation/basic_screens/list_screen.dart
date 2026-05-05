import 'package:flutter/material.dart';
import 'package:medidor_agua/src/presentation/basic_screens/columns_screen.dart';
import 'package:medidor_agua/src/presentation/basic_screens/row_screen.dart';
import 'package:medidor_agua/src/presentation/basic_screens/stack_screen.dart';
import 'package:medidor_agua/src/presentation/home/home_screen.dart';
import 'package:medidor_agua/src/presentation/login/login_screen.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu")),
      body: ListView(
        children: [
          ListTile(
            title: Text("Columnas"),
            onTap: () {
              navigate(context, ColumnsScreen());
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            title: Text("Filas"),
            onTap: () {
              navigate(context, RowScreen());
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            title: Text("Stack"),
            onTap: () {
              navigate(context, StackScreen());
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            title: Text("Home"),
            onTap: () {
              navigate(context, HomeScreen());
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
          ListTile(
            title: Text("Login"),
            onTap: () {
              navigate(context, LoginScreen());
            },
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ],
      ),
    );
  }

  void navigate(BuildContext context, Widget widget) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (newContext) {
          return widget;
        },
      ),
    );
  }
}
