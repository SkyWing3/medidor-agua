import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();

  final passController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isSelected = false;
  bool hidePass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: formKey,
          child: ListView(
            padding: EdgeInsets.all(16),
            shrinkWrap: true,
            children: [
              Image.asset("assets/icon/logo.png", height: 200),
              SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Correo electronico",
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  final emailValidation = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                  );
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  if (!emailValidation.hasMatch(value)) {
                    return "Correo electronico no valido";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: passController,
                keyboardType: TextInputType.text,
                obscureText: hidePass,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hidePass = !hidePass;
                      });
                    },
                    icon: Icon(
                      hidePass ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              CheckboxListTile(
                value: isSelected,
                onChanged: (value) {
                  setState(() {
                    isSelected = value ?? false;
                  });
                },
                title: Text("Recordar contraseña"),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              SizedBox(height: 24),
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
    );
  }
}

class StatefulButton extends StatefulWidget {
  const StatefulButton({super.key});

  @override
  State<StatefulButton> createState() => _StatefulButtonState();
}

class _StatefulButtonState extends State<StatefulButton> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
