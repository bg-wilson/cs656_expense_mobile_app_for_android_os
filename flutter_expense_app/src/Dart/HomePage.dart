import 'package:flutter/material.dart';
import 'UserPage.dart';


//this file is for the home page ui framework

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  //vars and helper functions here:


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

//expanded is how flutter delineates between children in the list instead of anooooothhher comma lol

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
                                                  builder: (context) => const UserPage(title: 'User Page'))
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
                                                builder: (context) => const UserPage(title: 'User Page'))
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








//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//         appBar: AppBar(
//             actions: <Widget>[
//               ElevatedButton(
//                 onPressed: DoNothingAction.new,
//                 style: ButtonStyle(
//                   alignment: Alignment.centerLeft,
//                   backgroundColor: WidgetStateProperty.resolveWith<Color?>(
//                         (Set<WidgetState> states){
//                           if (states.contains(WidgetState.pressed)) {
//                             return Theme
//                             .of(context)
//                             .colorScheme
//                             .primary
//                             .withValues(alpha: 0.2);
//                           }
//                           return null; },),
//                 ),
//                 child: const Text ('User'),),
//               body: Center(
//
//
//               ),
//             ]
//           ),
//         );
//   }
// }

