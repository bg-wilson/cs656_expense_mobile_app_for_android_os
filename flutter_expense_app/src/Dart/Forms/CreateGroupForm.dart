import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../SQLite/EntityDefs.dart';

const uuid = Uuid();

class GroupPageForm extends StatefulWidget{
  const GroupPageForm({super.key, this.title, this.userID, this.groupID});
  final String? title;
  final String? userID;
  final String? groupID;

  @override
  State<GroupPageForm> createState() => GroupPageFormState();
}

class GroupPageFormState extends State<GroupPageForm> {
  final formKey = GlobalKey<FormState>();
  String groupName = "";
  double groupSize = 0.0; //this needs to be a double for math
  String groupSizeForm = '';


  void save() async {

    final parsedGroupSize = double.tryParse(groupSizeForm);
    if(parsedGroupSize == null) {return;}

    if (!formKey.currentState!.validate()) {
      debugPrint('Form validation failed');
      return;
    }

    formKey.currentState!.save();
    final String groupID = uuid.v4();

    try {
      await GroupsDB.insertGroup(
        groupID: groupID,
        groupName: groupName,
        groupSize: groupSize
      );

      if (mounted) {
        setState(() {
          groupSize = parsedGroupSize;
          groupSizeForm = parsedGroupSize.toString();
        });
      }

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      debugPrint('Error saving group: $e');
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
          'Create Group',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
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
                initialValue: groupName,
                decoration: const InputDecoration(labelText: 'Group Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (value.length > 100) {
                    return 'Group Name cannot be more than 100 characters long';
                  }
                  return null;
                },
                onSaved: (value) => groupName = value?.trim() ?? '',
              ),
//TODO: add groupsize form
            TextFormField(
              initialValue: groupSize.toString(),
              decoration:  const InputDecoration(labelText: 'GroupSize'),
              validator:  (value) {
                if (value == null || value.isEmpty){
                  return 'Required';
                }
                if (groupSize > 100.0 || groupSize < 0){
                  return 'Group Size to Large/Small';
                }
                return null;
              },
                onChanged: (value) {groupSizeForm = value;
                },
                onSaved: (value) {groupSizeForm = value ?? '';
              }
            ),

              // //UserRent Field
              // TextFormField(
              //   key: ValueKey('${userID ?? 'no-user'}_$userIndividualRent'),
              //   initialValue: userIndividualRent.toString(),
              //   decoration: const InputDecoration(labelText: 'Your Total Rent'),
              //   onChanged: (value) {
              //     userIndividualRentForm = value;
              //   },
              //   onSaved: (value) {
              //     userIndividualRentForm = value ?? '';
              //   },
              // ),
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

