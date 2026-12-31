class TransactionModel {
  final int? id;
  final String tanggal;
  final double totalBelanja;
  final double uangBayar;
  final double kembalian;

  TransactionModel({
    this.id,
    required this.tanggal,
    required this.totalBelanja,
    required this.uangBayar,
    required this.kembalian,
  });

  // Object Dart -> Map (dipakai saat menyimpan ke SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tanggal': tanggal,
      'total_belanja': totalBelanja,
      'uang_bayar': uangBayar,
      'kembalian': kembalian,
    };
  }

  // Map SQLite -> Object Dart (dipakai saat membaca dari SQLite)
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      tanggal: map['tanggal'],
      totalBelanja: (map['total_belanja'] as num).toDouble(),
      uangBayar: (map['uang_bayar'] as num).toDouble(),
      kembalian: (map['kembalian'] as num).toDouble(),
    );
  }
}
