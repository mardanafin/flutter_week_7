import 'package:flutter/material.dart';
import 'package:flutter_sesi_5/colors.dart';
import 'package:flutter_sesi_5/komponen/card_products.dart';
import 'package:flutter_sesi_5/models/product_model.dart';
import 'package:flutter_sesi_5/pages/checkout.dart';
import 'package:flutter_sesi_5/providers/cart_provider.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_sesi_5/komponen/daftar_produk.dart';
import 'package:provider/provider.dart';

class CashierPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  int _jumlahItem = 0;
  final Map<int, int> _jumlahPerKartu = {};

  int get _totalHarga {
    var total = 0;

    for (final item in _jumlahPerKartu.entries) {
      final hargaSatuan = daftarProduk[item.key].harga;
      total += hargaSatuan * item.value;
    }

    return total;
  }

  void _ubahJumlahKartu(int index, int selisih) {
    final jumlahBaru = (_jumlahPerKartu[index] ?? 0) + selisih;
    if (jumlahBaru < 0) return;

    setState(() {
      _jumlahPerKartu[index] = jumlahBaru;
      _jumlahItem = _jumlahPerKartu.values.fold<int>(
        0,
        (total, jumlah) => total + jumlah,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        leadingWidth: 84,
        titleSpacing: 0,
        toolbarHeight: 72,
        title: Padding(
          padding: const EdgeInsets.only(right: 32),
          child: TextField(
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Cari Nama Produk atau SKU',
              prefixIcon: Icon(LucideIcons.search),
              filled: true,
              fillColor: const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(32, 0, 32, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Product/Item',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: daftarProduk.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.70,
                ),
                itemBuilder: (context, index) {
                  final produk = daftarProduk[index];

                  return CardProduct(
                    nama: produk.nama,
                    harga: produk.harga,
                    gambar: produk.gambar,
                    jumlah: _jumlahPerKartu[index] ?? 0,
                    onTambah: () {
                      _ubahJumlahKartu(index, 1);

                      final itemProduk = Product(
                        id: index,
                        nama: produk.nama,
                        harga: produk.harga.toDouble(),
                        stok: 1,
                      );

                      context.read<CartProvider>().addToCart(itemProduk);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${produk.nama} masuk keranjang!'),
                        ),
                      );
                    },
                    onKurang: () => _ubahJumlahKartu(index, -1),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutPage(
                  jumlahPerKartu: _jumlahPerKartu,
                  onPesananBerubah: (pesananBaru) {
                    setState(() {
                      _jumlahPerKartu
                        ..clear()
                        ..addAll(pesananBaru);

                      _jumlahItem = _jumlahPerKartu.values.fold<int>(
                        0,
                        (total, jumlah) => total + jumlah,
                      );
                    });
                  },
                ),
              ),
            );
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              spacing: 24,
              children: [
                Icon(LucideIcons.shoppingCartPlus, color: Colors.white),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '$_jumlahItem Item',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        NumberFormat.currency(
                          locale: 'id',
                          symbol: 'Rp ',
                        ).format(_totalHarga),
                        style: GoogleFonts.dmMono(
                          fontSize: 20,
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(LucideIcons.arrowRight, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
