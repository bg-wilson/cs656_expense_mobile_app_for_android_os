// import 'package:flutter/material.dart';

//TODO: implement button class -> I want to implement a generic button call
//it's not really necessary right now, but it would be nice in the future maybe...

//
// class Buttons{
//   var buttonLabel = '';
//
//   Buttons(buttonLabel);
//
//   void BasicElevatedButton(buttonLabel()) {
//     @override
//     Widget build(BuildContext context) {
//       return Scaffold(
//         appBar: AppBar(
//             actions:
//             <Widget>[
//               ElevatedButton(
//                 onPressed: DoNothingAction.new,
//                 style: ButtonStyle(
//                   backgroundColor: WidgetStateProperty.resolveWith<Color?>(
//                         (Set<WidgetState> states) {
//                       if (states.contains(WidgetState.pressed)) {
//                         return Theme
//                             .of(context)
//                             .colorScheme
//                             .primary
//                             .withValues(alpha: 0.5);
//                       }
//                       return null;
//                     },),
//                 ),
//                 child: Buttons(buttonLabel),
//               ),
//             ]
//         ),
//       );
//     }
//   }
// }