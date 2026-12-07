import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'TableDB.dart');

    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE UserNames (
            userID TEXT NOT NULL PRIMARY KEY,
            userName TEXT NOT NULL UNIQUE,
            userFirstName TEXT NOT NULL,
            userLastName TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE UserAuthentication (
            userPhoneNumber TEXT NOT NULL PRIMARY KEY,
            userEmail TEXT NOT NULL UNIQUE,
            FOREIGN KEY (userEmail) REFERENCES UserNames (userName)
          )
        ''');

        await db.execute('''
          CREATE TABLE Groups (
            groupID TEXT NOT NULL PRIMARY KEY,
            groupName TEXT NOT NULL,
            groupSize REAL NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE RentPerPerson (
            rentID TEXT NOT NULL,
            groupID TEXT NOT NULL,
            rentPerPerson REAL NOT NULL DEFAULT 0.0,
            PRIMARY KEY (rentID, groupID),
            FOREIGN KEY (groupID) REFERENCES Groups (groupID)
          )
        ''');

        await db.execute('''
          CREATE TABLE RentDetails (
            rentID TEXT NOT NULL PRIMARY KEY,
            groupID TEXT NOT NULL,
            rentDueDate TEXT NOT NULL,
            rentTotal REAL NOT NULL DEFAULT 0.0,
            FOREIGN KEY (rentID, groupID) REFERENCES RentPerPerson (rentID, groupID)
          )
        ''');

        await db.execute('''
          CREATE TABLE UserDetails (
            userID TEXT NOT NULL PRIMARY KEY,
            rentID TEXT,
            groupID TEXT,
            userIndividualRent REAL NOT NULL DEFAULT 0.0,
            FOREIGN KEY (userID) REFERENCES UserNames (userID),
            FOREIGN KEY (rentID, groupID) REFERENCES RentPerPerson (rentID, groupID)
          )
        ''');

        await db.execute('''
          CREATE TABLE UserCredentials (
            userID TEXT NOT NULL,
            userPhoneNumber TEXT NOT NULL,
            userPassword TEXT NOT NULL,
            PRIMARY KEY (userID, userPhoneNumber),
            FOREIGN KEY (userID) REFERENCES UserDetails (userID),
            FOREIGN KEY (userPhoneNumber) REFERENCES UserAuthentication (userPhoneNumber)
          )
        ''');

        await db.execute('''
          CREATE TABLE UserGroupLookUp (
            userID TEXT NOT NULL,
            groupID TEXT NOT NULL,
            PRIMARY KEY (userID, groupID),
            FOREIGN KEY (userID) REFERENCES UserNames (userID),
            FOREIGN KEY (groupID) REFERENCES Groups (groupID)
          )
        ''');
      },
    );
  }
}