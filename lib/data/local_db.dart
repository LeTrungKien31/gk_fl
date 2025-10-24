import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDB {
  static final LocalDB _i = LocalDB._internal();
  factory LocalDB() => _i;
  LocalDB._internal();

  Database? _db;
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'my_app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Tables
        await db.execute('''
          CREATE TABLE riders(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            phone TEXT,
            avatar_url TEXT
          );
        ''');

        await db.execute('''
          CREATE TABLE addresses(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            line1 TEXT NOT NULL,
            line2 TEXT,
            city TEXT,
            note TEXT
          );
        ''');

        await db.execute('''
          CREATE TABLE orders(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            code TEXT,
            status TEXT,            -- pending, assigned, picking, delivering, done, canceled
            eta_min INTEGER,
            eta_max INTEGER,
            rider_id INTEGER,
            address_id INTEGER,
            restaurant TEXT,
            FOREIGN KEY(rider_id) REFERENCES riders(id),
            FOREIGN KEY(address_id) REFERENCES addresses(id)
          );
        ''');

        // Seed sample
        await db.insert('riders', {
          'name': 'San pellegrino',
          'phone': '+49 176 1234567',
          'avatar_url': null
        });

        final addrId = await db.insert('addresses', {
          'line1': 'Oranienburger Straße 70, 10117 Berlin',
          'line2': 'Country yard building, 2nd floor',
          'city': 'Berlin',
          'note': "Please don't ring the bell, my kids are sleeping"
        });

        await db.insert('orders', {
          'code': 'ORD-10001',
          'status': 'assigned',
          'eta_min': 15,
          'eta_max': 20,
          'rider_id': 1,
          'address_id': addrId,
          'restaurant': 'Giuseppe Pizza'
        });
      },
    );
  }
}
