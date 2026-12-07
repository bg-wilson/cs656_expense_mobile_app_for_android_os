import 'package:flutter/material.dart';
import '../../SQLite/EntityDefs.dart';
import '../../SQLite/TableMaps.dart';
import '../Forms/CreateUserForm.dart';

import 'HomePage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});
  final String title;

  @override
  State<LoginPage> createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  String userName = '', userPassword = '';

  //trim gets rid of whitespace
  bool checkCredentials() {
    return userName.trim().isNotEmpty && userPassword.isNotEmpty;
  }

  Future<String?> resolveUserId() async {
    final trimmedUserName = userName.trim();
    if (trimmedUserName.isEmpty) {
      return null;
    }

    final db = await UserNamesDB.database;
    final rows = await db.query(
      'UserNames',
      columns: ['userID'],
      where: 'userName = ?',
      whereArgs: [trimmedUserName],
      limit: 1,
    );

    final String? existingUserId =
    rows.isNotEmpty ? rows.first['userID'] as String? : null;

    if (existingUserId == null || existingUserId.trim().isEmpty) {
      // No matching user ID found in the database
      return null;
    }
    return existingUserId.trim();
  }

  Future<void> goToHomePage() async {
    if (formKey.currentState!.validate() && checkCredentials()) {
      final String? resolvedUserId = await resolveUserId();
      if (!mounted) return;

      Navigator.push( context, MaterialPageRoute<void>(
          builder: (context) => HomePage(title: 'Home Page', userID: resolvedUserId),
        ),
      );
    }
  }

  void goToCreateAccount() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const UserPageForm(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title.isNotEmpty ? widget.title : 'Expense App',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: userName,
                decoration: const InputDecoration(labelText: 'Enter User Name'),
                onChanged: (value) {
                  userName = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (value.length > 100) {
                    return 'User Name cannot be more than 100 characters long';
                  }
                  return null;
                },
              ),
              TextFormField(
                initialValue: userPassword,
                decoration: const InputDecoration(labelText: 'Enter Password'),
                obscureText: true,
                onChanged: (value) {
                  userPassword = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextButton(
                onPressed: goToCreateAccount,
                child: const Text('Create an Account'),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: goToHomePage,
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}