import 'package:flutter/material.dart';
import '/validators.dart';
import 'welcome_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WelcomeScreen(email: _email),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://i.ibb.co/XZ8pr20Y/cuantos-tipos-de-nebulosas-existen-1.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.black,
              child: Center(
                child: Text(
                  'No se pudo cargar la imagen',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 60),
                Center(
                  child: Image.network(
                    'https://i.ibb.co/1fv9fT37/Logo-for-a-mobile-ap.png',
                    height: 200,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.error,
                      color: Colors.white,
                      size: 60,
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Correo electrónico",
                          hintText: "Ejemplo: usuario@ejemplo.com",
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white70,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: validateEmail,
                        onChanged: (value) => _email = value,
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Contraseña",
                          hintText: "Mínimo 6 caracteres",
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white70,
                        ),
                        obscureText: true,
                        validator: validatePassword,
                        onChanged: (value) => _password = value,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _submit,
                        child: Text('Ingresar'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
