import 'package:flutter/material.dart';
import '../services/api_service.dart';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  final emailRegExp = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final api = ApiService();

      await api.sendData({
        'action': 'login',
        'email': _loginController.text.trim(),
        'password': _passwordController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Запит на логін надіслано!')),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    maxWidth: mq.size.width > 420 ? 420 : mq.size.width),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Image.asset('assets/images/login.png', height: 140),
                      const SizedBox(height: 20),

                      // ЛОГІН / EMAIL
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
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          labelText: 'Пароль',
                          suffixIcon: IconButton(
                            icon: Icon(
                                _obscure ? Icons.visibility : Icons.visibility_off),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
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
                      ElevatedButton(onPressed: _submit, child: const Text('Увійти')),

                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, '/reset'),
                        child: const Text('Забули пароль?'),
                      ),
                      const SizedBox(height: 6),

                      OutlinedButton(
                        onPressed: () => Navigator.pushNamed(context, '/signup'),
                        child: const Text('Створити акаунт'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
