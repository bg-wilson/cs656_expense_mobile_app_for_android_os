# Data Types/Storage Classes

[SQLite in Flutter](https://docs.flutter.dev/cookbook/persistence/key-value)
[async](https://api.flutter.dev/flutter/dart-async/)
[Create a database in flutter video](https://www.youtube.com/watch?v=-_7hsbLgi2E)

SQLite DataTypes: https://www.sqlite.org/datatype3.html

PRIMARY TYPES
NULL. The value is a NULL value.

INTEGER. The value is a signed integer, stored in 0, 1, 2, 3, 4, 6, or 8 bytes depending on the magnitude of the value.

REAL. The value is a floating point value, stored as an 8-byte IEEE floating point number.

TEXT. The value is a text string, stored using the database encoding (UTF-8, UTF-16BE or UTF-16LE).

BLOB. The value is a blob of data, stored exactly as it was input.

*NOTE*  SQLite does not have a separate Boolean storage class. Instead, Boolean values are stored as integers 0 (false) and 1 (true).

        SQLite recognizes the keywords "TRUE" and "FALSE", as of version 3.23.0 (2018-04-02) but those keywords are really just alternative spellings for the integer literals 1 and 0 respectively.

**DATE/TIME**
SQLite does not have a storage class set aside for storing dates and/or times. Instead, the built-in Date And Time Functions of SQLite are capable of storing dates and times as TEXT, REAL, or INTEGER values:

    TEXT as ISO8601 strings ("YYYY-MM-DD HH:MM:SS.SSS").

    //What da heck is this??? 
    REAL as Julian day numbers, the number of days since noon in Greenwich on November 24, 4714 B.C. according to the proleptic Gregorian calendar. 
        ^
        |
        //Of course it's a thing... why wouldn't it be a thing? A=⌊Y/100⌋ --> B=⌊A/4⌋ --> C=2−A+B --> E=365.25×(Y+4716) --> F=30.6001×(M+1) --> JD=C+D+E+F−1524.5
        //i mean it's kinda cool ig, but also, why? like what is the point? is it just cuz someone got really excited about the gregorian calendar's advent? like...
        //*stares blankly in your general direction*

    
    INTEGER as Unix Time, the number of seconds since 1970-01-01 00:00:00 UTC.

    Applications can choose to store dates and times in any of these formats and freely convert between formats using the built-in date and time functions.

## Type Affinity

ALL normal types, like varchar, float, double, etc., are converted to the appropriate datatype. Types are not rigid, but they can be infered based on existing keywords.
Types are not automatically determined like in F# or other similar languages. 

#### Rules: Determination Of Column Affinity
For tables not declared as STRICT, the affinity of a column is determined by the declared type of the column, according to the following rules in the order shown:

1. If the declared type contains the string "INT" then it is assigned INTEGER affinity.

2. If the declared type of the column contains any of the strings "CHAR", "CLOB", or "TEXT" then that column has TEXT affinity. Notice that the type VARCHAR contains the string "CHAR" and is thus assigned TEXT affinity.

3. If the declared type for a column contains the string "BLOB" or if no type is specified then the column has affinity BLOB.

4. If the declared type for a column contains any of the strings "REAL", "FLOA", or "DOUB" then the column has REAL affinity.

5. Otherwise, the affinity is NUMERIC.

Note that the order of the rules for determining column affinity is important. A column whose declared type is "CHARINT" will match both rules 1 and 2 but the first rule takes precedence and so the column affinity will be INTEGER.