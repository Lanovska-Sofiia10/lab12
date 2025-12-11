import 'package:flutter/material.dart';
import 'widgets/sign_in_screen.dart';
import 'widgets/signup_screen.dart';
import 'widgets/reset_password_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(primarySwatch: Colors.indigo);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: base.copyWith(
        // AppBar
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 1,
        ),

        // TextField / InputDecoration
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: base.primaryColor, width: 2),
          ),
          floatingLabelStyle: TextStyle(color: base.primaryColor),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        ),

        // Elevated button style
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),

        // Outlined button style
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            side: BorderSide(color: base.primaryColor),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),

        // Text button style
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: const TextStyle(fontSize: 14, decoration: TextDecoration.underline),
          ),
        ),

        // Card / general visual density
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/reset': (context) => const ResetPasswordScreen(),
      },
    );
  }
}
