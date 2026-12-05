import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

//this file is for the home page ui framework

class UserPage extends StatefulWidget {
  const UserPage({super.key, required this.title});
  final String title;

  @override
  State<UserPage> createState() => UserPageState();
}

class UserPageState extends State<UserPage> {
  //vars and helper functions here:
  final TextEditingController userRentController = TextEditingController();

  get setSate => null;

  //this stops the text box from persisting
  @override
  void dispose(){
    userRentController.dispose();
    super.dispose();
  }

//widget implementation here:
  @override
  Widget build(buildContext) {

    var displaySaveButton = false;

    bool isDisplayButton() {
      return displaySaveButton == true;
    }

    return Scaffold(

      appBar: AppBar(
        title: Text('User', textAlign: .center, selectionColor: Colors.black),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        // shape: BeveledRectangleBorder(borderRadius: .all(Radius.circular(0.2)),
      ),


      body: ElevatedButton(
        onPressed: (){
          Navigator.pop(context as BuildContext); //return to previous page
        },
        style: ButtonStyle(
          alignment: Alignment.centerLeft,
          backgroundColor: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> states){
              if (states.contains(WidgetState.pressed)) {
                return Theme
                    .of(context as BuildContext)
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
              child:
                  Column(
                    children: [
                      TextField(
                          controller: userRentController,
                          onTap: () {
                            displaySaveButton = true;
                          },
                      ),
                      if(isDisplayButton())
                        ElevatedButton(
                          onPressed: () {
                            //TODO: Implement UserDetails.UserIndividualRent SQLite Prepared Statement
                            print('userInput ${userRentController.text}');
                          },
                          style: ButtonStyle(
                            alignment: .center,
                            backgroundColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states){
                              if (states.contains(WidgetState.pressed)) {
                                return Theme
                                    .of(context as BuildContext)
                                    .colorScheme
                                    .primary
                                    .withValues(alpha: 0.2);
                              }
                              return null;
                            }),
                          ),
                          child: Text('Save'),),
                    ],
                  ),

            ),
      ),
    );
  }
} //UserPage class END








