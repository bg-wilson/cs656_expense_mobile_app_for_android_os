import 'package:uuid/uuid.dart';

/*
This file is for quick lookup/retrieval/storage. We chose dictionaries because we am more familiar
with how they work. Plus dictionaries offer constant speed O(1).
The other nice thing about dictionaries is that we could use them as hash tables
in the future (if necessary).

In our case, we could probably just define each query individually, but this allows for future, possible engineering considerations, without much extra work.
*/

//we use initializer lists to double check we have the correct value for our IDs
//since each ID can technically be null (abstract final <type> class)
//normally strings cannot be null, but we need it to be possible so that we can compare it elsewhere
const uuid = Uuid();

class UserAuthentication {
  final String userPhoneNumber;
  final String userEmail;

  UserAuthentication({
    required this.userPhoneNumber,
    required this.userEmail,
  });

  Map<String, dynamic> toMap() => {
    'userPhoneNumber': userPhoneNumber,
    'userEmail': userEmail,
  };

  factory UserAuthentication.fromMap(Map<String, dynamic> map) {
    return UserAuthentication(
      userPhoneNumber: map['userPhoneNumber'] as String,
      userEmail: map['userEmail'] as String,
    );
  }
}

class UserName {
  final String userID;
  final String userName;
  final String userFirstName;
  final String? userLastName;

  UserName({
    String? userID,
    required this.userName,
    required this.userFirstName,
    this.userLastName,
  }) : userID = userID ?? uuid.v4();

  Map<String, dynamic> toMap() => {
    'userID': userID,
    'userName': userName,
    'userFirstName': userFirstName,
    'userLastName': userLastName,
  };

  factory UserName.fromMap(Map<String, dynamic> map) {
    return UserName(
      userID: map['userID'] as String,
      userName: map['userName'] as String,
      userFirstName: map['userFirstName'] as String,
      userLastName: map['userLastName'] as String?,
    );
  }
}

class UserCredentials {
  final String userID;
  final String userPhoneNumber;
  final String userPassword;

  UserCredentials({
    required this.userID,
    required this.userPhoneNumber,
    required this.userPassword,
  });

  Map<String, dynamic> toMap() => {
    'userID': userID,
    'userPhoneNumber': userPhoneNumber,
    'userPassword': userPassword,
  };

  factory UserCredentials.fromMap(Map<String, dynamic> map) {
    return UserCredentials(
      userID: map['userID'] as String,
      userPhoneNumber: map['userPhoneNumber'] as String,
      userPassword: map['userPassword'] as String,
    );
  }
}

class UserDetails {
  final String userID;
  final double userIndividualRent;

  UserDetails({
    String? userID,
    this.userIndividualRent = 0.0,
  }) : userID = userID ?? uuid.v4();

  Map<String, dynamic> toMap() => {
    'userID': userID,
    'userIndividualRent': userIndividualRent,
  };

  factory UserDetails.fromMap(Map<String, dynamic> map) {
    return UserDetails(
      userID: map['userID'] as String,
      userIndividualRent: (map['userIndividualRent'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

//had to change name in dart
class Groups {
  final String groupID;
  final String groupName;
  final double groupSize;

  Groups({
    String? groupID,
    required this.groupName,
    required this.groupSize,
  }) : groupID = groupID ?? uuid.v4();

  Map<String, dynamic> toMap() => {
    'groupID': groupID,
    'groupName': groupName,
    'groupSize': groupSize,
  };

  factory Groups.fromMap(Map<String, dynamic> map) {
    return Groups(
      groupID: map['groupID'] as String,
      groupName: map['groupName'] as String,
      groupSize: (map['groupSize'] as num).toDouble(),
    );
  }
}

class RentDetails {
  final String rentID;
  final String groupID;
  final String rentDueDate;
  final double rentTotal;

  RentDetails({
    String? rentID,
    required this.groupID,
    required this.rentDueDate,
    this.rentTotal = 0.0,
  }) : rentID = rentID ?? uuid.v4();

  Map<String, dynamic> toMap() => {
    'rentID': rentID,
    'groupID': groupID,
    'rentDueDate': rentDueDate,
    'rentTotal': rentTotal,
  };

  factory RentDetails.fromMap(Map<String, dynamic> map) {
    return RentDetails(
      rentID: map['rentID'] as String,
      groupID: map['groupID'] as String,
      rentDueDate: map['rentDueDate'] as String,
      rentTotal: (map['rentTotal'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class RentPerPerson {
  final String rentID;
  final String groupID;
  final double rentPerPerson;

  RentPerPerson({
    required this.rentID,
    required this.groupID,
    this.rentPerPerson = 0.0,
  });

  Map<String, dynamic> toMap() => {
    'rentID': rentID,
    'groupID': groupID,
    'rentPerPerson': rentPerPerson,
  };

  factory RentPerPerson.fromMap(Map<String, dynamic> map) {
    return RentPerPerson(
      rentID: map['rentID'] as String,
      groupID: map['groupID'] as String,
      rentPerPerson: (map['rentPerPerson'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class UserGroupLookup {
  final String userID;
  final String groupID;

  UserGroupLookup({
    required this.userID,
    required this.groupID,
  });

  Map<String, dynamic> toMap() => {
    'userID': userID,
    'groupID': groupID,
  };

  factory UserGroupLookup.fromMap(Map<String, dynamic> map) {
    return UserGroupLookup(
      userID: map['userID'] as String,
      groupID: map['groupID'] as String,
    );
  }
}