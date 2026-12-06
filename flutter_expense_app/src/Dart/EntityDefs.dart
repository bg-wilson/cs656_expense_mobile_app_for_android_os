import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'TableDB.dart';

const _uuid = Uuid();

class UserNamesDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<String> insertUserName({
    String? userID,
    required String userName,
    required String userFirstName,
    String? userLastName,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    final id = userID ?? _uuid.v4();
    await db.insert(
      'UserNames',
      {
        'userID': id,
        'userName': userName,
        'userFirstName': userFirstName,
        'userLastName': userLastName,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
    return id;
  }
}


class UserAuthenticationDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<int> insertUserAuthentication({
    required String userPhoneNumber,
    required String userEmail,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    return db.insert(
      'UserAuthentication',
      {
        'userPhoneNumber': userPhoneNumber,
        'userEmail': userEmail,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
  }
}


class GroupsDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<String> insertGroup({
    String? groupID,
    required String groupName,
    required double groupSize,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    final id = groupID ?? _uuid.v4();
    await db.insert(
      'Groups',
      {
        'groupID': id,
        'groupName': groupName,
        'groupSize': groupSize,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
    return id;
  }
}


class RentPerPersonDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<String> insertRentPerPerson({
    String? rentID,
    required String groupID,
    double rentPerPerson = 0.0,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    final id = rentID ?? _uuid.v4();
    await db.insert(
      'RentPerPerson',
      {
        'rentID': id,
        'groupID': groupID,
        'rentPerPerson': rentPerPerson,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
    return id;
  }
}


class RentDetailsDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<String> insertRentDetails({
    String? rentID,
    required String groupID,
    required String rentDueDate, // ISO-8601 string, e.g., '2026-12-01'
    double rentTotal = 0.0,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    final id = rentID ?? _uuid.v4();
    await db.insert(
      'RentDetails',
      {
        'rentID': id,
        'groupID': groupID,
        'rentDueDate': rentDueDate,
        'rentTotal': rentTotal,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
    return id;
  }
}


class UserDetailsDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<String> insertUserDetails({
    String? userID,
    String? rentID,
    String? groupID,
    double userIndividualRent = 0.0,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    final id = userID ?? _uuid.v4();
    await db.insert(
      'UserDetails',
      {
        'userID': id,
        'rentID': rentID,
        'groupID': groupID,
        'userIndividualRent': userIndividualRent,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
    return id;
  }
}


class UserCredentialsDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<int> insertUserCredentials({
    required String userID,
    required String userPhoneNumber,
    required String userPassword,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    return db.insert(
      'UserCredentials',
      {
        'userID': userID,
        'userPhoneNumber': userPhoneNumber,
        'userPassword': userPassword,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
  }
}


class UserGroupLookUpDB {
  static Future<Database> get database => AppDatabase.database;

  static Future<int> insertUserGroupLookUp({
    required String userID,
    required String groupID,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await database;
    return db.insert(
      'UserGroupLookUp',
      {
        'userID': userID,
        'groupID': groupID,
      },
      conflictAlgorithm: conflictAlgorithm,
    );
  }
}