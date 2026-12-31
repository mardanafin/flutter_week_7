import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  // 1. Pola Singleton: hanya boleh ada 1 pintu koneksi database di aplikasi
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // 2. Getter database: kalau sudah terbuka pakai yang ada, kalau belum buat baru
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pos_mandiri.db');
    return _database!;
  }

  // 3. Cari lokasi penyimpanan di perangkat & buka file database
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // 4. Membuat tabel otomatis saat database pertama kali terbentuk
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE produk (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        harga REAL NOT NULL,
        stok INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE transaksi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tanggal TEXT NOT NULL,
        total_belanja REAL NOT NULL,
        uang_bayar REAL NOT NULL,
        kembalian REAL NOT NULL
      )
    ''');
  }
}
