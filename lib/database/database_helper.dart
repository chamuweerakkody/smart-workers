import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

String hashPassword(String password) {
  final bytes = utf8.encode(password);
  final digest = sha256.convert(bytes);
  return digest.toString();
}

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('smart_workers.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 16,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    await db.execute('DROP TABLE IF EXISTS active_session');
    await db.execute('DROP TABLE IF EXISTS notifications');
    await db.execute('DROP TABLE IF EXISTS messages');
    await db.execute('DROP TABLE IF EXISTS bookings');
    await db.execute('DROP TABLE IF EXISTS worker_services');
    await db.execute('DROP TABLE IF EXISTS worker_details');
    await db.execute('DROP TABLE IF EXISTS reviews');
    await db.execute('DROP TABLE IF EXISTS user_cards');
    await db.execute('DROP TABLE IF EXISTS user_addresses');
    await db.execute('DROP TABLE IF EXISTS users');
    await db.execute('DROP TABLE IF EXISTS services');
    await _createDB(db, newVersion);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const textNullableType = 'TEXT';
    const integerType = 'INTEGER NOT NULL';
    const integerDefaultZero = 'INTEGER DEFAULT 0';
    const realDefaultZero = 'REAL DEFAULT 0.0';

    // Users table
    await db.execute('''
      CREATE TABLE users (
        id $idType,
        name $textType,
        phone $textType UNIQUE,
        password $textType,
        role $textType,
        profile_picture TEXT DEFAULT 'default',
        email TEXT DEFAULT '',
        id_number TEXT DEFAULT '',
        created_at TEXT DEFAULT '',
        deferred_fee REAL DEFAULT 0.0,
        continuous_cash_count INTEGER DEFAULT 0
      )
    ''');

    // Worker details table
    await db.execute('''
      CREATE TABLE worker_details (
        id $idType,
        user_id $integerType,
        id_number $textNullableType,
        location $textNullableType,
        travel_radius $textNullableType,
        bio $textNullableType,
        rating $realDefaultZero,
        reviews_count $integerDefaultZero,
        is_verified INTEGER DEFAULT 0,
        bank_name $textNullableType,
        card_holder $textNullableType,
        card_type $textNullableType,
        card_number $textNullableType,
        expiry_date $textNullableType,
        cvv $textNullableType,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Worker services table
    await db.execute('''
      CREATE TABLE worker_services (
        id $idType,
        worker_id $integerType,
        service_name $textType,
        experience $textType,
        hourly_rate $textType,
        location TEXT DEFAULT 'Not Provided',
        travel_radius TEXT DEFAULT '0 km',
        description TEXT DEFAULT 'No description provided yet.',
        FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Bookings table
    await db.execute('''
      CREATE TABLE bookings (
        id $idType,
        user_id $integerType,
        worker_id $integerType,
        service_name $textType,
        customer_name $textType,
        customer_phone $textType,
        booking_date $textType,
        booking_time $textType,
        total_payment $textType,
        status $textType DEFAULT 'PENDING',
        payment_date TEXT,
        address TEXT,
        base_payment REAL DEFAULT 0.0,
        client_fee REAL DEFAULT 0.0,
        provider_fee REAL DEFAULT 0.0,
        hourly_rate REAL DEFAULT 0.0,
        extra_hours REAL DEFAULT 0.0,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Messages table
    await db.execute('''
      CREATE TABLE messages (
        id $idType,
        sender_id $integerType,
        receiver_id $integerType,
        content $textType,
        timestamp $integerType,
        is_read INTEGER DEFAULT 0,
        FOREIGN KEY (sender_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (receiver_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Notifications table
    await db.execute('''
      CREATE TABLE notifications (
        id $idType,
        user_id $integerType,
        title $textType,
        content $textType,
        timestamp $integerType,
        is_read INTEGER DEFAULT 0,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Reviews table
    await db.execute('''
      CREATE TABLE reviews (
        id $idType,
        booking_id $integerType,
        user_id $integerType,
        worker_id $integerType,
        rating REAL,
        review_text $textType,
        customer_name $textType,
        timestamp $integerType,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (worker_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // User cards table
    await db.execute('''
      CREATE TABLE user_cards (
        id $idType,
        user_id $integerType,
        card_holder $textType,
        card_type $textType,
        card_number $textType,
        expiry $textType,
        cvv $textType,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // User addresses table
    await db.execute('''
      CREATE TABLE user_addresses (
        id $idType,
        user_id $integerType,
        title $textType,
        address $textType,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Active session table
    await db.execute('''
      CREATE TABLE active_session (
        id $idType,
        user_id $integerType
      )
    ''');

    // Services table
    await db.execute('''
      CREATE TABLE services (
        id $idType,
        name TEXT UNIQUE,
        icon $textType
      )
    ''');

    // Seed Initial Data
    await _seedInitialData(db);
  }

  Future _seedInitialData(Database db) async {
    // Seed default services
    final services = [
      {'name': 'Gardener', 'icon': 'assets/icons/gardner.png'},
      {'name': 'Plumber', 'icon': 'assets/icons/plumber.png'},
      {'name': 'Electrician', 'icon': 'assets/icons/electrician.png'},
      {'name': 'Carpenter', 'icon': 'assets/icons/carpenter.png'},
      {'name': 'Painter', 'icon': 'assets/icons/painter.png'},
    ];

    for (var s in services) {
      await db.insert('services', s);
    }
  }

  // --- GENERAL HELPER QUERIES ---

  // Auth queries
  Future<Map<String, dynamic>?> login(String phone, String password, String role) async {
    final db = await instance.database;
    final hashedPassword = hashPassword(password);
    final maps = await db.query(
      'users',
      where: 'phone = ? AND password = ? AND role = ?',
      whereArgs: [phone, hashedPassword, role],
    );
    if (maps.isNotEmpty) return maps.first;
    return null;
  }

  Future<int> signup(Map<String, dynamic> userMap) async {
    final db = await instance.database;
    final userMapCopy = Map<String, dynamic>.from(userMap);
    userMapCopy['password'] = hashPassword(userMap['password']);
    userMapCopy['created_at'] = DateTime.now().toIso8601String().split('T')[0];
    final id = await db.insert('users', userMapCopy);
    
    // If the role is Smart Worker, initialize their worker_details
    if (userMap['role'] == 'Smart Worker') {
      await db.insert('worker_details', {
        'user_id': id,
        'location': 'Not Provided',
        'travel_radius': '0 km',
        'bio': 'No bio provided yet.',
        'rating': 0.0,
        'reviews_count': 0,
        'is_verified': 0
      });
    }
    return id;
  }

  Future<Map<String, dynamic>?> getUserById(int userId) async {
    final db = await instance.database;
    final list = await db.query('users', where: 'id = ?', whereArgs: [userId]);
    if (list.isNotEmpty) return list.first;
    return null;
  }

  Future<void> updateDeferredFeeAndCashCount({
    required int userId,
    required double deferredFee,
    required int continuousCashCount,
  }) async {
    final db = await instance.database;
    await db.update(
      'users',
      {
        'deferred_fee': deferredFee,
        'continuous_cash_count': continuousCashCount,
      },
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  // Service Provider Listing
  Future<List<Map<String, dynamic>>> getProvidersByService(String serviceName) async {
    final db = await instance.database;
    return await db.rawQuery('''
      SELECT u.id, u.name, u.phone, u.profile_picture, 
             wd.id_number, wd.rating, wd.reviews_count, wd.is_verified, 
             ws.service_name, ws.experience, ws.hourly_rate,
             ws.location, ws.travel_radius, ws.description AS bio
      FROM users u
      JOIN worker_details wd ON u.id = wd.user_id
      JOIN worker_services ws ON u.id = ws.worker_id
      WHERE ws.service_name = ?
    ''', [serviceName]);
  }

  // Update Worker Business Details
  Future<void> updateWorkerDetails({
    required int userId,
    required String name,
    required String idNumber,
    required String location,
    required String travelRadius,
    required String bio,
    required Map<String, Map<String, String>> services,
  }) async {
    final db = await instance.database;
    
    // 1. Update Name in Users table
    await db.update('users', {'name': name}, where: 'id = ?', whereArgs: [userId]);

    // 2. Update Worker details
    await db.update('worker_details', {
      'id_number': idNumber,
      'location': location,
      'travel_radius': travelRadius,
      'bio': bio,
    }, where: 'user_id = ?', whereArgs: [userId]);

    // 3. Update Services: Remove all old services and insert new ones
    await db.delete('worker_services', where: 'worker_id = ?', whereArgs: [userId]);
    
    for (var entry in services.entries) {
      await db.insert('worker_services', {
        'worker_id': userId,
        'service_name': entry.key,
        'experience': entry.value['experience'] ?? '1 Year',
        'hourly_rate': entry.value['rate'] ?? '1500 LKR/hr',
        'location': entry.value['location'] ?? 'Not Provided',
        'travel_radius': entry.value['travel_radius'] ?? '0 km',
        'description': entry.value['description'] ?? 'No description provided yet.',
      });
    }
  }

  Future<Map<String, dynamic>?> getWorkerProfile(int userId) async {
    final db = await instance.database;
    final results = await db.rawQuery('''
      SELECT u.name, u.phone, u.profile_picture, u.email,
             wd.id_number, wd.location, wd.travel_radius, wd.bio, wd.rating, wd.reviews_count, wd.is_verified,
             wd.bank_name, wd.card_holder, wd.card_type, wd.card_number, wd.expiry_date, wd.cvv
      FROM users u
      JOIN worker_details wd ON u.id = wd.user_id
      WHERE u.id = ?
    ''', [userId]);

    if (results.isEmpty) return null;

    final services = await db.query('worker_services', where: 'worker_id = ?', whereArgs: [userId]);
    
    final profile = Map<String, dynamic>.from(results.first);
    profile['services'] = services;
    return profile;
  }

  // Booking CRUD
  Future<int> createBooking(Map<String, dynamic> booking) async {
    final db = await instance.database;
    final bookingCopy = Map<String, dynamic>.from(booking);
    if (!bookingCopy.containsKey('payment_date') || bookingCopy['payment_date'] == null) {
      bookingCopy['payment_date'] = DateFormat('dd MMM yyyy').format(DateTime.now());
    }
    final id = await db.insert('bookings', bookingCopy);

    // Auto-create a notification for the worker
    await db.insert('notifications', {
      'user_id': booking['worker_id'],
      'title': 'New Booking Request',
      'content': 'You have a new request for ${booking['service_name']} on ${booking['booking_date']} at ${booking['booking_time']}.',
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'is_read': 0
    });

    // Auto-create a notification for the customer (Client side)
    await db.insert('notifications', {
      'user_id': booking['user_id'],
      'title': 'Booking Placed Successfully',
      'content': 'Your booking for ${booking['service_name']} on ${booking['booking_date']} has been placed successfully.',
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'is_read': 0
    });

    return id;
  }

  /// Adds extra time to an active booking and notifies the customer.
  Future<void> addExtraTime(int bookingId, double extraHours) async {
    final db = await instance.database;
    final rows = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
    if (rows.isEmpty) return;
    final booking = rows.first;

    final hourlyRate = (booking['hourly_rate'] as num?)?.toDouble() ?? 0.0;
    final prevExtraHours = (booking['extra_hours'] as num?)?.toDouble() ?? 0.0;
    final prevBasePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
    final prevClientFee = (booking['client_fee'] as num?)?.toDouble() ?? 0.0;
    final totalPaymentStr = booking['total_payment']?.toString() ?? '';
    final isCard = totalPaymentStr.contains('Card');
    final paymentMethod = isCard ? 'Card' : 'Cash';

    // Accumulate extra hours
    final newExtraHours = prevExtraHours + extraHours;
    final extraCharge = extraHours * hourlyRate;
    final newBasePay = prevBasePay + extraCharge;

    // Keep the client fee unchanged (do not add platform fee on the extra hours)
    double newClientFee = prevClientFee;

    final newTotal = newBasePay + newClientFee;
    final newTotalPaymentStr = 'Rs. ${newTotal.toStringAsFixed(2)} ($paymentMethod)';

    await db.update('bookings', {
      'extra_hours': newExtraHours,
      'base_payment': newBasePay,
      'client_fee': newClientFee,
      'total_payment': newTotalPaymentStr,
    }, where: 'id = ?', whereArgs: [bookingId]);

    // Notify the customer
    final userId = booking['user_id'] as int?;
    if (userId != null) {
      await db.insert('notifications', {
        'user_id': userId,
        'title': '⏱ Extra Time Added',
        'content': 'Your service provider added ${extraHours.toStringAsFixed(1)} extra hour(s). '
            'Additional charge: Rs. ${extraCharge.toStringAsFixed(2)}. '
            'New total: Rs. ${newTotal.toStringAsFixed(2)}.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0,
      });
    }
  }

  Future<List<Map<String, dynamic>>> getBookingsForUser(int userId, String status) async {
    final db = await instance.database;
    String query = '''
      SELECT b.id, b.user_id, b.worker_id, b.service_name, b.customer_name, b.customer_phone, b.booking_date, b.booking_time, b.total_payment, b.status, b.payment_date, b.address,
             b.base_payment, b.client_fee, b.provider_fee, b.hourly_rate, b.extra_hours,
             w.name as worker_name, w.profile_picture as worker_profile_picture, wd.location as worker_location, wd.rating as worker_rating
      FROM bookings b
      LEFT JOIN users w ON b.worker_id = w.id
      LEFT JOIN worker_details wd ON w.id = wd.user_id
      WHERE b.user_id = ?
    ''';
    
    if (status != 'ALL') {
      if (status == 'ONGOING') {
        query += " AND (b.status = 'STARTED' OR b.status = 'UNPAID' OR b.status = 'ONGOING')";
      } else if (status == 'PENDING') {
        query += " AND (b.status = 'PENDING' OR b.status = 'ACCEPTED')";
      } else {
        query += " AND b.status = '$status'";
      }
    }

    query += " ORDER BY b.id DESC";

    return await db.rawQuery(query, [userId]);
  }

  Future<int> getActiveBookingCountForUser(int userId) async {
    final db = await instance.database;
    final result = await db.rawQuery(
      "SELECT COUNT(*) as count FROM bookings WHERE user_id = ? AND status IN ('PENDING', 'ACCEPTED', 'ONGOING', 'STARTED', 'UNPAID')",
      [userId]
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<Map<String, dynamic>>> getBookingsForWorker(int workerId, String status) async {
    final db = await instance.database;
    String query = '''
      SELECT b.id, b.user_id, b.worker_id, b.service_name, b.customer_name, b.customer_phone, b.booking_date, b.booking_time, b.total_payment, b.status, b.payment_date, b.address,
             b.base_payment, b.client_fee, b.provider_fee, b.hourly_rate, b.extra_hours,
             c.name as customer_real_name, c.phone as customer_real_phone
      FROM bookings b
      LEFT JOIN users c ON b.user_id = c.id
      WHERE b.worker_id = ?
    ''';

    if (status != 'ALL') {
      query += " AND b.status = '$status'";
    }

    query += " ORDER BY b.id DESC";

    return await db.rawQuery(query, [workerId]);
  }

  Future<void> updateBookingStatus(int bookingId, String newStatus, {String? cancelledBy}) async {
    final db = await instance.database;
    if (newStatus == 'COMPLETED') {
      final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
      await db.update('bookings', {
        'status': newStatus,
        'payment_date': todayStr,
      }, where: 'id = ?', whereArgs: [bookingId]);
    } else {
      await db.update('bookings', {'status': newStatus}, where: 'id = ?', whereArgs: [bookingId]);
    }

    final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
    if (bookingList.isNotEmpty) {
      final booking = bookingList.first;
      final totalPayment = booking['total_payment'] ?? '';

      // If card payment and not yet refunded, perform automated simulation refund
      final isCard = totalPayment.toString().contains('Card');
      if (newStatus == 'CANCELLED' && isCard && !totalPayment.toString().contains('Refunded')) {
        await db.update('bookings', {
          'total_payment': "$totalPayment (Refunded)",
        }, where: 'id = ?', whereArgs: [bookingId]);

        // Insert Refund notification
        await db.insert('notifications', {
          'user_id': booking['user_id'],
          'title': 'Refund Initiated',
          'content': 'A full refund of $totalPayment has been initiated to your card for the cancelled booking of ${booking['service_name']}. The funds will appear in your account within 3-5 business days.',
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'is_read': 0
        });
      }
      
      String customerContent = 'Your booking for ${booking['service_name']} is now $newStatus.';

      if (newStatus == 'CANCELLED') {
        if (cancelledBy == 'customer') {
          // Notify the worker
          await db.insert('notifications', {
            'user_id': booking['worker_id'],
            'title': 'Task Cancelled',
            'content': 'Customer ${booking['customer_name']} has cancelled the booking.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
          // Also notify the customer
          await db.insert('notifications', {
            'user_id': booking['user_id'],
            'title': 'Booking Cancelled',
            'content': 'You have successfully cancelled your booking for ${booking['service_name']}.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
        } else if (cancelledBy == 'worker') {
          // Notify the customer
          await db.insert('notifications', {
            'user_id': booking['user_id'],
            'title': 'Booking Cancelled',
            'content': 'The worker has cancelled your booking for ${booking['service_name']}.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
          // Also notify the worker
          await db.insert('notifications', {
            'user_id': booking['worker_id'],
            'title': 'Task Cancelled',
            'content': 'You have successfully cancelled the task request for ${booking['customer_name']}.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
        } else {
          // Fallback if cancelledBy is not specified: notify both
          await db.insert('notifications', {
            'user_id': booking['worker_id'],
            'title': 'Task Cancelled',
            'content': 'The booking for ${booking['service_name']} has been cancelled.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
          await db.insert('notifications', {
            'user_id': booking['user_id'],
            'title': 'Booking Cancelled',
            'content': 'Your booking for ${booking['service_name']} has been cancelled.',
            'timestamp': DateTime.now().millisecondsSinceEpoch,
            'is_read': 0
          });
        }
      } else {
        // Notify the customer
        await db.insert('notifications', {
          'user_id': booking['user_id'],
          'title': 'Booking Status Update',
          'content': customerContent,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'is_read': 0
        });

        // Also notify the worker
        await db.insert('notifications', {
          'user_id': booking['worker_id'],
          'title': 'Task Status Updated',
          'content': 'You have updated task status for ${booking['customer_name']} to $newStatus.',
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'is_read': 0
        });

        if (newStatus == 'COMPLETED') {
          // Only send immediate payment notifications if it was a Cash payment.
          // Card payments trigger these notifications when the customer completes card payment post-job.
          if (booking['total_payment'].toString().contains('Cash')) {
            // Payment notification to worker
            await db.insert('notifications', {
              'user_id': booking['worker_id'],
              'title': 'Payment Received',
              'content': 'Customer ${booking['customer_name']} has paid ${booking['total_payment']}.',
              'timestamp': DateTime.now().millisecondsSinceEpoch,
              'is_read': 0
            });

            // Payment notification to customer
            await db.insert('notifications', {
              'user_id': booking['user_id'],
              'title': 'Payment Completed',
              'content': 'Your payment of ${booking['total_payment']} has been successfully completed.',
              'timestamp': DateTime.now().millisecondsSinceEpoch,
              'is_read': 0
            });
          }
        }
      }
    }
  }

  Future<void> completeCardPayment(int bookingId, String updatedPayment) async {
    final db = await instance.database;
    final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
    await db.update(
      'bookings', 
      {
        'total_payment': updatedPayment,
        'status': 'COMPLETED',
        'payment_date': todayStr,
      }, 
      where: 'id = ?', 
      whereArgs: [bookingId]
    );

    final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
    if (bookingList.isNotEmpty) {
      final booking = bookingList.first;

      final basePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
      final providerFee = (booking['provider_fee'] as num?)?.toDouble() ?? 0.0;
      final netEarnings = basePay - providerFee;

      // Payout notification to worker
      await db.insert('notifications', {
        'user_id': booking['worker_id'],
        'title': 'Payment Received',
        'content': 'Customer ${booking['customer_name']} has paid $updatedPayment.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0
      });

      // Platform charge notification to worker
      if (providerFee > 0) {
        await db.insert('notifications', {
          'user_id': booking['worker_id'],
          'title': 'Platform Charge Deducted',
          'content': 'A platform fee of Rs. ${providerFee.toStringAsFixed(2)} was deducted. Your net earnings: Rs. ${netEarnings.toStringAsFixed(2)}.',
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'is_read': 0
        });
      }

      // Receipt notification to customer
      await db.insert('notifications', {
        'user_id': booking['user_id'],
        'title': 'Payment Completed',
        'content': 'Your payment of $updatedPayment has been successfully completed.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0
      });
    }
  }

  Future<void> completeCashPayment(int bookingId, String updatedPayment) async {
    final db = await instance.database;
    final todayStr = DateFormat('dd MMM yyyy').format(DateTime.now());
    await db.update(
      'bookings', 
      {
        'total_payment': updatedPayment,
        'status': 'COMPLETED',
        'payment_date': todayStr,
      }, 
      where: 'id = ?', 
      whereArgs: [bookingId]
    );

    final bookingList = await db.query('bookings', where: 'id = ?', whereArgs: [bookingId]);
    if (bookingList.isNotEmpty) {
      final booking = bookingList.first;

      final basePay = (booking['base_payment'] as num?)?.toDouble() ?? 0.0;
      final providerFee = (booking['provider_fee'] as num?)?.toDouble() ?? 0.0;
      final netEarnings = basePay - providerFee;

      // Payout notification to worker
      await db.insert('notifications', {
        'user_id': booking['worker_id'],
        'title': 'Payment Confirmed',
        'content': 'You confirmed cash payment of $updatedPayment.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0
      });

      // Platform charge notification to worker
      if (providerFee > 0) {
        await db.insert('notifications', {
          'user_id': booking['worker_id'],
          'title': 'Platform Charge Deducted',
          'content': 'A platform fee of Rs. ${providerFee.toStringAsFixed(2)} was deducted. Your net earnings: Rs. ${netEarnings.toStringAsFixed(2)}.',
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'is_read': 0
        });
      }

      // Receipt notification to customer
      await db.insert('notifications', {
        'user_id': booking['user_id'],
        'title': 'Payment Completed',
        'content': 'Your cash payment of $updatedPayment has been confirmed.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0
      });
    }
  }

  Future<void> requestCashPayment(int bookingId, String updatedPayment) async {
    final db = await instance.database;
    await db.update(
      'bookings',
      {'total_payment': updatedPayment},
      where: 'id = ?',
      whereArgs: [bookingId],
    );
  }

  // Chats & Inbox Queries
  Future<List<Map<String, dynamic>>> getMessagesBetween(int userA, int userB) async {
    final db = await instance.database;
    return await db.query(
      'messages',
      where: '(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)',
      whereArgs: [userA, userB, userB, userA],
      orderBy: 'timestamp ASC',
    );
  }

  Future<void> sendMessage(int senderId, int receiverId, String content) async {
    final db = await instance.database;
    await db.insert('messages', {
      'sender_id': senderId,
      'receiver_id': receiverId,
      'content': content,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'is_read': 0,
    });
  }

  Future<void> markMessagesAsRead(int myUserId, int contactId) async {
    final db = await instance.database;
    await db.update(
      'messages',
      {'is_read': 1},
      where: 'sender_id = ? AND receiver_id = ? AND is_read = 0',
      whereArgs: [contactId, myUserId],
    );
  }

  Future<int> getUnreadMessageCount(int userId) async {
    final db = await instance.database;
    final result = await db.rawQuery('''
      SELECT COUNT(*) as count 
      FROM messages 
      WHERE receiver_id = ? AND is_read = 0
    ''', [userId]);
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<List<Map<String, dynamic>>> getInboxFor(int userId) async {
    final db = await instance.database;
    // Get unique other users with whom we have exchanged messages
    final result = await db.rawQuery('''
      SELECT DISTINCT 
        CASE WHEN sender_id = ? THEN receiver_id ELSE sender_id END as contact_id
      FROM messages
      WHERE sender_id = ? OR receiver_id = ?
    ''', [userId, userId, userId]);

    List<Map<String, dynamic>> inboxList = [];

    for (var row in result) {
      final contactId = row['contact_id'] as int;
      
      // Fetch details of contact (including profile_picture)
      String contactName = '';
      String contactRole = '';
      String contactProfilePic = 'default';

      if (contactId == -99) {
        contactName = "Customer Support";
        contactRole = "Support";
      } else if (contactId == -100) {
        contactName = "Service Provider Support";
        contactRole = "Support";
      } else {
        final contactUser = await db.query('users', columns: ['name', 'role', 'profile_picture'], where: 'id = ?', whereArgs: [contactId]);
        if (contactUser.isEmpty) continue;
        contactName = contactUser.first['name'] as String? ?? 'User $contactId';
        contactRole = contactUser.first['role'] as String? ?? '';
        contactProfilePic = contactUser.first['profile_picture'] as String? ?? 'default';
      }

      // Count unread messages from contactId to userId
      final unreadResult = await db.rawQuery('''
        SELECT COUNT(*) as count 
        FROM messages 
        WHERE sender_id = ? AND receiver_id = ? AND is_read = 0
      ''', [contactId, userId]);
      final unreadCount = Sqflite.firstIntValue(unreadResult) ?? 0;

      // Fetch last message
      final lastMsgResult = await db.query(
        'messages',
        where: '(sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)',
        whereArgs: [userId, contactId, contactId, userId],
        orderBy: 'timestamp DESC',
        limit: 1
      );

      if (lastMsgResult.isNotEmpty) {
        final lastMsg = lastMsgResult.first;
        inboxList.add({
          'contact_id': contactId,
          'name': contactName,
          'role': contactRole,
          'profile_picture': contactProfilePic,
          'last_message': lastMsg['content'],
          'timestamp': lastMsg['timestamp'],
          'unread_count': unreadCount,
        });
      }
    }

    // Sort inbox list by timestamp desc
    inboxList.sort((a, b) => (b['timestamp'] as int).compareTo(a['timestamp'] as int));
    return inboxList;
  }

  // Notifications
  Future<List<Map<String, dynamic>>> getNotificationsFor(int userId) async {
    final db = await instance.database;
    return await db.query('notifications', where: 'user_id = ?', whereArgs: [userId], orderBy: 'timestamp DESC');
  }

  Future<void> markNotificationsAsRead(int userId) async {
    final db = await instance.database;
    await db.update('notifications', {'is_read': 1}, where: 'user_id = ?', whereArgs: [userId]);
  }

  // --- PASSWORD RESET ---
  Future<bool> resetPassword(String phone, String newPassword) async {
    final db = await instance.database;
    final hashedPassword = hashPassword(newPassword);
    final count = await db.update(
      'users',
      {'password': hashedPassword},
      where: 'phone = ?',
      whereArgs: [phone],
    );
    return count > 0;
  }

  // --- USER CARDS CRUD ---
  Future<List<Map<String, dynamic>>> getCardsForUser(int userId) async {
    final db = await instance.database;
    return await db.query('user_cards', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<int> addCard(Map<String, dynamic> card) async {
    final db = await instance.database;
    return await db.insert('user_cards', card);
  }

  Future<int> deleteCard(int cardId) async {
    final db = await instance.database;
    return await db.delete('user_cards', where: 'id = ?', whereArgs: [cardId]);
  }

  // --- USER ADDRESSES CRUD ---
  Future<List<Map<String, dynamic>>> getAddressesForUser(int userId) async {
    final db = await instance.database;
    return await db.query('user_addresses', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<int> addAddress(Map<String, dynamic> address) async {
    final db = await instance.database;
    return await db.insert('user_addresses', address);
  }

  Future<int> deleteAddress(int addressId) async {
    final db = await instance.database;
    return await db.delete('user_addresses', where: 'id = ?', whereArgs: [addressId]);
  }

  Future<int> updateAddress(int addressId, Map<String, dynamic> address) async {
    final db = await instance.database;
    return await db.update('user_addresses', address, where: 'id = ?', whereArgs: [addressId]);
  }

  // --- REVIEWS CRUD ---
  Future<List<Map<String, dynamic>>> getReviewsForWorker(int workerId) async {
    final db = await instance.database;
    return await db.rawQuery('''
      SELECT r.*, u.profile_picture as customer_profile_picture
      FROM reviews r
      LEFT JOIN users u ON r.user_id = u.id
      WHERE r.worker_id = ?
      ORDER BY r.timestamp DESC
    ''', [workerId]);
  }

  Future<int> addReview(Map<String, dynamic> review) async {
    final db = await instance.database;
    final id = await db.insert('reviews', review);

    // Auto-recalculate worker's average rating and count
    final workerId = review['worker_id'];
    final reviews = await db.query('reviews', columns: ['rating'], where: 'worker_id = ?', whereArgs: [workerId]);
    if (reviews.isNotEmpty) {
      double total = 0.0;
      for (var r in reviews) {
        total += (r['rating'] as num).toDouble();
      }
      double average = total / reviews.length;
      await db.update('worker_details', {
        'rating': average,
        'reviews_count': reviews.length
      }, where: 'user_id = ?', whereArgs: [workerId]);
    }

    // Auto-create notification for worker
    await db.insert('notifications', {
      'user_id': workerId,
      'title': 'New Rating & Review',
      'content': '${review['customer_name']} rated you ${review['rating']} stars: "${review['review_text']}"',
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'is_read': 0
    });

    return id;
  }

  // --- WORKER BANK DETAILS ---
  Future<void> updateWorkerBankDetails({
    required int userId,
    required String bankName,
    required String cardHolder,
    required String cardType,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
  }) async {
    final db = await instance.database;
    await db.update('worker_details', {
      'bank_name': bankName,
      'card_holder': cardHolder,
      'card_type': cardType,
      'card_number': cardNumber,
      'expiry_date': expiryDate,
      'cvv': cvv,
    }, where: 'user_id = ?', whereArgs: [userId]);
  }

  // --- ACTIVE SESSION PERSISTENCE ---
  Future<void> saveActiveSession(int userId) async {
    final db = await instance.database;
    await db.delete('active_session'); // Clear any previous session
    await db.insert('active_session', {'user_id': userId});
  }

  Future<void> clearActiveSession() async {
    final db = await instance.database;
    await db.delete('active_session');
  }

  Future<Map<String, dynamic>?> getActiveSessionUser() async {
    final db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query('active_session');
    if (maps.isNotEmpty) {
      final userId = maps.first['user_id'];
      final List<Map<String, dynamic>> userMaps = await db.query(
        'users',
        where: 'id = ?',
        whereArgs: [userId],
      );
      if (userMaps.isNotEmpty) {
        return userMaps.first;
      }
    }
    return null;
  }

  Future<int> updateUserProfilePicture(int userId, String avatarType) async {
    final db = await instance.database;
    return await db.update(
      'users',
      {'profile_picture': avatarType},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  Future<int> updateUserPersonalInfo({
    required int userId,
    required String name,
    required String email,
    required String phone,
    required String idNumber,
  }) async {
    final db = await instance.database;
    return await db.update(
      'users',
      {
        'name': name,
        'email': email,
        'phone': phone,
        'id_number': idNumber,
      },
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  // --- ADMIN HELPER QUERIES ---

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await instance.database;
    return await db.rawQuery('''
      SELECT u.*, 
             wd.id_number, wd.location, wd.travel_radius, wd.bio, wd.rating, wd.reviews_count, wd.is_verified,
             ws.service_name, ws.experience, ws.hourly_rate
      FROM users u
      LEFT JOIN worker_details wd ON u.id = wd.user_id
      LEFT JOIN (
        SELECT worker_id, 
               GROUP_CONCAT(service_name, ', ') as service_name,
               GROUP_CONCAT(experience, ', ') as experience,
               GROUP_CONCAT(hourly_rate, ', ') as hourly_rate
        FROM worker_services
        GROUP BY worker_id
      ) ws ON u.id = ws.worker_id
      ORDER BY u.role DESC, u.name ASC
    ''');
  }

  Future<void> updateWorkerVerification(int userId, int isVerified) async {
    final db = await instance.database;
    await db.update(
      'worker_details',
      {'is_verified': isVerified},
      where: 'user_id = ?',
      whereArgs: [userId],
    );

    if (isVerified == 1) {
      await db.insert('notifications', {
        'user_id': userId,
        'title': 'Profile Verified! 🎉',
        'content': 'Congratulations! Your professional business profile has been reviewed and verified by the admin. You now have the verified badge on your profile.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0,
      });
    } else {
      await db.insert('notifications', {
        'user_id': userId,
        'title': 'Verification Status Update',
        'content': 'Your professional verification status has been updated. Please contact support if you have any questions.',
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'is_read': 0,
      });
    }
  }

  Future<void> deleteUser(int userId) async {
    final db = await instance.database;
    await db.delete('users', where: 'id = ?', whereArgs: [userId]);
    // Cascade deletes handle references in sub-tables automatically
  }

  Future<List<Map<String, dynamic>>> getAllBookings() async {
    final db = await instance.database;
    return await db.rawQuery('''
      SELECT b.*, 
             c.name as customer_real_name, 
             w.name as worker_real_name
      FROM bookings b
      LEFT JOIN users c ON b.user_id = c.id
      LEFT JOIN users w ON b.worker_id = w.id
      ORDER BY b.id DESC
    ''');
  }

  Future<List<Map<String, dynamic>>> getAllMessages() async {
    final db = await instance.database;
    return await db.rawQuery('''
      SELECT m.*, 
             s.name as sender_name, 
             r.name as receiver_name
      FROM messages m
      LEFT JOIN users s ON m.sender_id = s.id
      LEFT JOIN users r ON m.receiver_id = r.id
      ORDER BY m.timestamp DESC
    ''');
  }

  // --- SERVICE MANAGEMENT HELPER QUERIES ---

  Future<List<Map<String, dynamic>>> getServices() async {
    final db = await instance.database;
    return await db.query('services', orderBy: 'name ASC');
  }

  Future<int> addService(String name, String icon) async {
    final db = await instance.database;
    final normalized = name.trim();
    if (normalized.isEmpty) return -1;

    // Case-insensitive check
    final existing = await db.query(
      'services',
      where: 'LOWER(name) = ?',
      whereArgs: [normalized.toLowerCase()],
    );

    if (existing.isNotEmpty) {
      return -1;
    }

    return await db.insert('services', {
      'name': normalized,
      'icon': icon,
    });
  }

  Future<int> deleteService(int id) async {
    final db = await instance.database;
    return await db.delete('services', where: 'id = ?', whereArgs: [id]);
  }
}
