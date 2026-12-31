import 'package:flutter/foundation.dart';
import 'package:flutter_sesi_5/models/product_model.dart';

class CartProvider with ChangeNotifier {
  // DAFTAR ITEM DI DALAM KERANJANG KASIR
  final List<Product> _items = [];

  // getter untuk membaca data dari luar
  List<Product> get items => _items;

  // tambah produk ke keranjang + notifikasi ui
  void addToCart(Product product) {
    _items.add(product);
    notifyListeners();
  }

  // hapus produk dari keranjang + notifikasi ui
  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  // hitung total harga belanja
  double get totalHarga => _items.fold(0, (sum, item) => sum + item.harga);
}
