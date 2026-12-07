import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../SQLite/EntityDefs.dart';
import '../../SQLite/TableMaps.dart';
import '../Forms/CreateGroupForm.dart';

const uuid = Uuid();

class GroupPage extends StatefulWidget {
  const GroupPage({super.key, required this.title, this.userID});
  final String title;
  final String? userID;

  @override
  State<GroupPage> createState() => GroupPageState();
}

class GroupPageState extends State<GroupPage> {
  String? userID;
  bool isLoading = true;
  final formKey = GlobalKey<FormState>();
  String? groupID;
  Groups? currentGroup;

  @override
  void initState() {
    super.initState();
    userID = widget.userID;
    loadGroupID();
  }

  /***************************
      check if groupID exists
   **************************/

  Future<String?> resolveGroupId() async {
    //we need to use userID to lookup if a group exists already
    //if the group hasn't been created, then this will flag and we can instantiate
    //groupID and use that as an FK to get to GroupsDB
    if (userID == null || userID!.trim().isEmpty) {
      return null;
    }

    final db = await UserGroupLookUpDB.database;
    final rows = await db.query(
      'UserGroupLookup',
      columns: ['groupID'],
      where: 'userID = ?',
      whereArgs: [userID],
      limit: 1,
    );

    final String? existingGroupID =
    rows.isNotEmpty ? rows.first['groupID'] as String? : null;

    if (existingGroupID == null || existingGroupID.trim().isEmpty) {
      return null;
    }
    return existingGroupID;
  }

  Future<void> loadGroupDetails(String targetGroupId) async {
    final db = await GroupsDB.database;
    final rows = await db.query(
      'Groups',
      where: 'groupID = ?',
      whereArgs: [targetGroupId],
      limit: 1,
    );

    if (mounted) {
      setState(() {
        currentGroup = rows.isNotEmpty ? Groups.fromMap(rows.first) : null;
      });
    }
  }

  Future<void> loadGroupID() async {
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    final resolvedId = await resolveGroupId();
    if (resolvedId == null || resolvedId.trim().isEmpty) {
      if (mounted) {
        setState(() {
          groupID = null;
          currentGroup = null;
          isLoading = false;
        });
      }
      return;
    }

    await loadGroupDetails(resolvedId);

    if (mounted) {
      setState(() {
        groupID = resolvedId;
        isLoading = false;
      });
    }
  }

  Future<void> goToGroupsFormPage() async {
    final String newGroupID = uuid.v4();
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => GroupPageForm(
          userID: userID ?? '',
          groupID: newGroupID,
        ),
      ),
    );
    await loadGroupID();
  }

  bool isGroupIDNull() {
    return !isLoading && (groupID == null || groupID!.trim().isEmpty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Group Details',
          textAlign: .center,
          selectionColor: Colors.black,
          style: TextStyle(fontSize: 32, fontWeight: .bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.black,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : isGroupIDNull()
          ? Center(
        child: ElevatedButton(
          onPressed: goToGroupsFormPage,
          child: const Text('Create Group'),
        ),
      )
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Group ID: ${currentGroup?.groupID ?? groupID ?? ''}'),
            const SizedBox(height: 8),
            Text('Group Name: ${currentGroup?.groupName ?? ''}'),
            const SizedBox(height: 8),
            Text('Group Size: ${currentGroup?.groupSize ?? 0.0}'),
          ],
        ),
      ),
    );
  }
}