import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../SQLite/EntityDefs.dart';

const uuid = Uuid();

class UserPageForm extends StatefulWidget {
  const UserPageForm({super.key});

  @override
  State<UserPageForm> createState() => UserPageFormState();
}

class UserPageFormState extends State<UserPageForm> {
  final formKey = GlobalKey<FormState>();
  String
  userName = "",
      userFirstName = "",
      userLastName = "",
      userPhoneNumber = "",
      userEmail = "";

  void save() async {
    if (!formKey.currentState!.validate()) {
      debugPrint('Form validation failed');
      return;
    }

    formKey.currentState!.save();
    final String userID = uuid.v4();

    try {
      await UserNamesDB.insertUserName(
        userID: userID,
        userName: userName,
        userFirstName: userFirstName,
        userLastName: userLastName.isEmpty ? null : userLastName,
      );

      await UserAuthenticationDB.insertUserAuthentication(
        userPhoneNumber: userPhoneNumber,
        userEmail: userEmail,
      );

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      debugPrint('Error saving user: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create Account',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: userName,
                decoration: const InputDecoration(labelText: 'User Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (value.length > 100) {
                    return 'User Name cannot be more than 100 characters long';
                  }
                  return null;
                },
                onSaved: (value) => userName = value?.trim() ?? '',
              ),
              TextFormField(
                initialValue: userFirstName,
                decoration: const InputDecoration(labelText: 'User First Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (value.length > 100) {
                    return 'First Name cannot be more than 100 characters long';
                  }
                  return null;
                },
                onSaved: (value) => userFirstName = value?.trim() ?? '',
              ),
              TextFormField(
                initialValue: userLastName,
                decoration: const InputDecoration(labelText: 'User Last Name'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return null;
                  }
                  if (value.length > 100) {
                    return 'Last Name cannot be more than 100 characters long';
                  }
                  return null;
                },
                onSaved: (value) => userLastName = value?.trim() ?? '',
              ),
              TextFormField(
                initialValue: userPhoneNumber,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required for Account Authentication';
                  }
                  if (value.length > 30) {
                    return 'Phone Number must be less than 30 characters long';
                  }
                  return null;
                },
                onSaved: (value) => userPhoneNumber = value?.trim() ?? '',
              ),
              TextFormField(
                initialValue: userEmail,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required for Account Authentication';
                  }
                  if (value.length > 100) {
                    return 'Email must be less than 100 characters long';
                  }
                  return null;
                },
                onSaved: (value) => userEmail = value?.trim() ?? '',
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: save,
                    child: const Text('Save'),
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