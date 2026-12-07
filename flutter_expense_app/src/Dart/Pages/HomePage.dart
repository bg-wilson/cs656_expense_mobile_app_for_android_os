import 'package:flutter/material.dart';
import 'UserPage.dart';
import 'GroupPage.dart';


//this file is for the home page ui framework

//essentially, we need to pass all primary keys and foreign keys from the parent page into the Navigator.
//otherwise we will have to look them up for each page instance.
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title, required this.userID});
  final String title;
  final String? userID;

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  //vars and helper functions here:
  String? userID;

  //we gotta do this to keep passing userID. It's essentially a fancy setter where we grab the value from the widget constructor
  @override
  void initState(){
    super.initState();
    userID = widget.userID;
  }

  //widget implementation here:

  @override
  Widget build(buildContext) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Expense App', textAlign: .center, selectionColor: Colors.black, style: TextStyle(fontSize: 32, fontWeight: .bold),),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        // shape: BeveledRectangleBorder(borderRadius: .all(Radius.circular(0.2)),
      ),


    //I have tried everything to get these @#$)#$*%U's to align properly and I really don't know what I am supposed to do rn.
      //I mean, I guess I could try looking up a tutorial, but I am probably just to tired to comprehend any more API documentation.
      //anyway, there's probably a lot of fluff in here that needs to be deleted.
      body:
          Padding( padding: EdgeInsetsGeometry.zero,
            child: Row(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  child: Column(
                    verticalDirection: .down, //this stacks them on top of each other... nevermind i have no idea how this shit works
                    // mainAxisSize: .max,
                    // mainAxisAlignment: .end,
                    // spacing: 20,
                    children: [
                      Padding(padding: EdgeInsets.all(5.0)),
                      //BUTTON 1
                      Expanded(
                          child:
                              SizedBox(
                                child:
                                Row(
                                  verticalDirection: .down,
                                  spacing: 10.0,
                                    children: [
                                      Expanded(
                                        child:
                                        Container(
                                          padding: EdgeInsets.symmetric(vertical: 50),
                                          child:
                                          ElevatedButton(
                                            onPressed: (){
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute<void>(
                                                  builder: (context) => UserPage(title: 'User Page', userId: userID,))
                                              );
                                            },
                                            style: ButtonStyle(
                                              backgroundColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states){
                                                if (states.contains(WidgetState.pressed)) {
                                                  return Theme
                                                      .of(context)
                                                      .colorScheme
                                                      .primary
                                                      .withValues(alpha: 0.2);
                                                }
                                                return null;
                                              }),
                                            ),
                                            child: Text('User', textAlign: .center, textScaler: .linear(2.5),),
                                          ),
                                        ),
                                      )],
                                ),
                              ),
                      ),
                ]),
          ),

                //Button 2

                Expanded(
                    child: Column(
                        verticalDirection: .down, //this stacks them on top of each other... nevermind i have no idea how this shit works
                        // mainAxisSize: .max,
                        // mainAxisAlignment: .end,
                        // spacing: 20,
                        children: [
                    Padding(padding: EdgeInsets.all(5.0)),
                        //BUTTON 1
                        Expanded(
                          child:
                          SizedBox(
                            child:
                            Row(
                              verticalDirection: .down,
                              spacing: 10.0,
                              children: [
                                Expanded(
                                  child:
                                  Container(
                                    padding: EdgeInsets.symmetric(vertical: 50),
                                    child:
                                    ElevatedButton(
                                      onPressed: (){
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute<void>(
                                                builder: (context) => const GroupPage(title: 'Group Page'))
                                        );
                                      },
                                      style: ButtonStyle(
                                        backgroundColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states){
                                          if (states.contains(WidgetState.pressed)) {
                                            return Theme
                                                .of(context)
                                                .colorScheme
                                                .primary
                                                .withValues(alpha: 0.2);
                                          }
                                          return null;
                                        }),
                                      ),
                                      child: Text('Group', textAlign: .center, textScaler: .linear(2.5),),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                    ]),
                )],
            ),
          ),
    );
  }
} //HomePageState class END

