import 'package:flutter/material.dart';
import 'pages/Login.dart';

//This file is for building the initial state of the app.
//i.e. HomePage


//Stateless widget is basically for display only
//so this is the page display for the
class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.teal),
      ),
      home: const LoginPage(title: 'Log in',),
    );
  }
}