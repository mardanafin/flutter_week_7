class Product {
  final int? id;
  final String nama;
  final double harga;
  final int stok;

  Product({
    this.id,
    required this.nama,
    required this.harga,
    required this.stok,
  });

  // konversi dari object dart ke map (untuk disimpan ke sqlite)
  Map<String, dynamic> toMap() {
    return {'id': id, 'nama': nama, 'harga': harga, 'stok': stok};
  }

  // konversi dari map sqlite ke object dart (saat membaca data)
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      nama: map['nama'],
      harga: (map['harga'] as num).toDouble(),
      stok: map['stok'],
    );
  }
}
