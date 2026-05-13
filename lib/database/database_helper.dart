import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';

import '../utility/AppStrings.dart';

class DatabaseHelper {
  static Database? _database;
  static final DatabaseHelper instance = DatabaseHelper._init();

  DatabaseHelper._init();

  Future<Database> get database async {
    _database ??= await _initDB('${AppStrings.appName}.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  // 👉 CREATE TABLE
  Future _createDB(Database db, int version) async {
    // USERS TABLE
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        phone TEXT,
        address TEXT
      )
    ''');

    // ADDRESSES TABLE 🔥
    await db.execute('''
    CREATE TABLE addresses(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      userId INTEGER,
      addressLine TEXT,
      city TEXT,
      state TEXT,
      pincode TEXT,
      type TEXT,
      isDefault INTEGER DEFAULT 0,
      FOREIGN KEY (userId) REFERENCES users(id)
    )
  ''');

    // 📦 ORDERS TABLE
    await db.execute('''
         CREATE TABLE orders(
             id INTEGER PRIMARY KEY AUTOINCREMENT,
              userId INTEGER,
            
              pickupAddress TEXT,
              dropAddress TEXT,
              vehicle TEXT,
            
              orderAmount REAL,
              orderStatus TEXT,
              createdAt TEXT
           )        
    ''');

    // 💳 PAYMENTS TABLE
    await db.execute('''
      CREATE TABLE payments(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        orderId INTEGER,
      
        amount REAL,
        paymentMode TEXT, -- cash / online
        paymentStatus TEXT, -- pending / success / failed
      
        transactionId TEXT,
      
        createdAt TEXT,
      
        FOREIGN KEY (orderId) REFERENCES orders(id)
      )
    ''');

    // 🚖 TRIP TABLE
    await db.execute('''
    CREATE TABLE trip_table(

      id INTEGER PRIMARY KEY AUTOINCREMENT,

      bookingUserName TEXT,
      bookingUserPhone TEXT,
      bookingUserEmail TEXT,

      pickupAddress TEXT,
      pickupLat REAL,
      pickupLng REAL,
      pickupPersonName TEXT,
      pickupPersonPhone TEXT,

      dropAddress TEXT,
      dropLat REAL,
      dropLng REAL,
      dropPersonName TEXT,
      dropPersonPhone TEXT,

      vehicleType TEXT,
      fare TEXT,

      distance TEXT,
      duration TEXT,

      driverName TEXT,
      driverPhone TEXT,
      driverVehicleNo TEXT,
      driverRating TEXT,

      rideStatus TEXT,
      paymentStatus TEXT,

      createdAt TEXT
    )
''');

  }

  // 👉 HANDLE UPDATE (important)
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute("ALTER TABLE users ADD COLUMN address TEXT");
    }
  }
}