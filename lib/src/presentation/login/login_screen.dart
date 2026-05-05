import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Placeholder(fallbackWidth: 100, fallbackHeight: 100),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Correo electronico",
                    icon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Campo obligatorio";
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: passController,
                  decoration: InputDecoration(
                    labelText: "Contraseña",
                    icon: Icon(Icons.password),
                    suffixIcon: IconButton(
                      onPressed: () {
                        // TODO: Mostrar contraseña
                      },
                      icon: Icon(Icons.remove_red_eye),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Campo obligatorio";
                    }
                    return null;
                  },
                ),
                FilledButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          content: Text("Formulario no valido"),
                          showCloseIcon: true,
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  child: Text("INGRESAR"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
