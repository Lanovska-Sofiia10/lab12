import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  final emailRegExp = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

  @override
  void dispose() {
    _nameController.dispose();
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _register() async {
    if (_formKey.currentState!.validate()) {

      final api = ApiService();
      await api.sendData({
        'action': 'signup',
        'name': _nameController.text.trim(),
        'email': _loginController.text.trim(),
        'password': _passwordController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Запит на реєстрацію надіслано!')),
      );

      Navigator.pop(context);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // ІМ'Я
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Ім’я користувача'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Введіть ім’я';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // EMAIL
                    TextFormField(
                      controller: _loginController,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Введіть email';
                        }
                        if (!emailRegExp.hasMatch(v.trim())) {
                          return 'Некоректний email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // ПАРОЛЬ
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Пароль'),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Введіть пароль';
                        }
                        if (v.length < 7) {
                          return 'Пароль має бути мінімум 7 символів';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(onPressed: _register, child: const Text('Зареєструватися')),
                    const SizedBox(height: 10),

                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Назад до входу'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
