import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/utils/utils.dart';
import '../../SQLite/EntityDefs.dart';
import '../../SQLite/TableMaps.dart';

//this file is for the home page ui framework

class UserPage extends StatefulWidget {
  const UserPage({super.key, required this.title, this.userId});
  final String title;
  final String? userId;

  @override
  State<UserPage> createState() => UserPageState();
}

class UserPageState extends State<UserPage> {
  //vars and helper functions here:
  var displaySaveButton = false;

  double userIndividualRent = 0.0;
  String? userID;
  bool isLoading = true;
  final formKey = GlobalKey<FormState>();
  String userIndividualRentForm = '';
  String? userName;

  // final TextEditingController userRentController = TextEditingController();

  // //this stops the text box from persisting
  // @override
  // void dispose(){
  //   userRentController.dispose();
  //   super.dispose();
  // }

  @override
  void initState() {
    super.initState();
    userID = widget.userId;
    loadUserRent();
  }

  Future<String?> resolveUserId() async {
    if (widget.userId != null && widget.userId!.trim().isNotEmpty) {
      return widget.userId!.trim();
    }

    final db = await UserNamesDB.database;
    final rows = await db.query(
      'UserNames',
      columns: ['userID'],
      where: 'userName = ?',
      whereArgs: [userName],
      limit: 1,
    );

    final String? existingUserId =
    rows.isNotEmpty ? rows.first['userID'] as String? : null;

    if (existingUserId == null || existingUserId.trim().isEmpty) {
      return null;
    }
    return existingUserId;
  }

  Future<void> loadUserRent() async {
    final resolvedId = await resolveUserId();
    if (resolvedId == null || resolvedId.trim().isEmpty) {
      if (mounted) {
        setState(() {
          userID = null;
          userIndividualRent = 0.0;
          userIndividualRentForm = '0.0';
          isLoading = false;
        });
      }
      return;
    }

    final rent = await UserDetailsDB.getUserIndividualRent(resolvedId);
    if (mounted) {
      setState(() {
        userID = resolvedId;
        userIndividualRent = rent;
        userIndividualRentForm = rent.toString();
        isLoading = false;
      });
    }
  }

  Future<void> setUserIndividualRent() async {
    if (userID == null || userID!.trim().isEmpty) return;

    final parsedRent = double.tryParse(userIndividualRentForm.trim());
    if (parsedRent == null) return;

    final updated = await UserDetailsDB.setUserIndividualRent(
      userID: userID!,
      rent: parsedRent,
    );

    if (updated == 0) {
      await UserDetailsDB.insertUserDetails(
        userID: userID!,
        userIndividualRent: parsedRent,
      );
    }

    if (mounted) {
      setState(() {
        userIndividualRent = parsedRent;
        userIndividualRentForm = parsedRent.toString();
      });
    }
  }

  Future<void> save() async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      await setUserIndividualRent();
    }
  }

  bool isDisplayButton() {
    return displaySaveButton == true;
  }

//widget implementation here:
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text('User Details', textAlign: .center, selectionColor: Colors.black, style: TextStyle(fontSize: 32, fontWeight: .bold),),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.black,
        // shape: BeveledRectangleBorder(borderRadius: .all(Radius.circular(0.2)),
      ),


      body: ElevatedButton(
        onPressed: (){
          Navigator.pop(context); //return to previous page
        },
        style: ButtonStyle(
          alignment: Alignment.centerLeft,
          backgroundColor: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> states){
              if (states.contains(WidgetState.pressed)) {
                return Theme
                    .of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.2);
              }
              return null; },),
        ),
        child: const Text ('Return Home'),
      ),
      bottomSheet: Padding(
        padding: EdgeInsetsGeometry.all(40),
        child:
        Center(
          child: isLoading
              ? const CircularProgressIndicator()
              : Column(
              children: [
                Expanded(child:
                //container for input field
                Container(
                  decoration:
                  ShapeDecoration(
                    shape: RoundedRectangleBorder(
                        side: BorderSide(
                            color: Colors.black87
                        ),
                        borderRadius: BorderRadiusGeometry.all(Radius.circular(0.05))
                    ),
                  ),

                  child: Form(
                    key: formKey,
                    child: Column(
                        children: [

                          //UserRent Field
                          TextFormField(
                            key: ValueKey('${userID ?? 'no-user'}_$userIndividualRent'),
                            initialValue: userIndividualRent.toString(),
                            decoration: const InputDecoration(labelText: 'Your Total Rent'),
                            onChanged: (value) {
                              userIndividualRentForm = value;
                            },
                            onSaved: (value) {
                              userIndividualRentForm = value ?? '';
                            },
                          ),

                          //save button section
                          // if(isDisplayButton())

                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: .end,
                            children: [
                              TextButton(
                                onPressed: (){
                                  Navigator.of(context).pop();
                                },
                                child: const Text('Cancel'),
                              ),
                              ElevatedButton(
                                onPressed:
                                save,
                                child: Text('Save'),
                              ),
                            ],
                          ),

                          //display userIndividualRent
                          Container(
                            alignment: .center,
                            width: (400.0),
                            height: (200.0),
                            clipBehavior: .hardEdge,
                            decoration: BoxDecoration(color: Colors.purpleAccent),
                            child: Column(
                                children: [
                                  Text(
                                    '$userIndividualRent',
                                    textAlign: .center,
                                    textScaler: .linear(2.0),
                                    style: TextStyle(fontSize: 32, fontWeight: .bold, color: Colors.white54, decorationThickness: 1.5, decorationColor: Colors.blueGrey),
                                  ),
                                ]
                            ),
                          )
                        ]
                    ),
                  ),
                ),
                ),
              ]
          ),

        ),
      ),
    );
  }
} //UserPage class END