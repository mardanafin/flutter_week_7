import 'package:flutter/material.dart';
import 'package:flutter_sesi_5/colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../komponen/daftar_produk.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({
    super.key,
    required this.jumlahPerKartu,
    required this.onPesananBerubah,
  });

  final Map<int, int> jumlahPerKartu;
  final ValueChanged<Map<int, int>> onPesananBerubah;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  late final Map<int, int> _pesanan;

  @override
  void initState() {
    super.initState();
    _pesanan = Map<int, int>.of(widget.jumlahPerKartu)
      ..removeWhere((_, jumlah) => jumlah <= 0);
  }

  void _ubahJumlah(int indeks, int selisih) {
    final jumlahBaru = (_pesanan[indeks] ?? 0) + selisih;

    setState(() {
      if (jumlahBaru <= 0) {
        _pesanan.remove(indeks);
      } else {
        _pesanan[indeks] = jumlahBaru;
      }
    });
    widget.onPesananBerubah(Map<int, int>.of(_pesanan));
  }

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    final subtotal = _pesanan.entries.fold<int>(
      0,
      (total, item) => total + daftarProduk[item.key].harga * item.value,
    );

    final jumlahItem = _pesanan.values.fold<int>(
      0,
      (total, jumlah) => total + jumlah,
    );

    const pajak = 0;
    const diskon = 0;
    final estimasiTagihan = subtotal + pajak - diskon;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0,
        title: Text(
          'Daftar Pesanan',
          style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 16),
                child: Text(
                  'Pesanan',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(onPressed: null, child: Text('+ Diskon')),
            ],
          ),
          const Divider(),
          if (_pesanan.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Keranjang kosong'),
            ),
          for (final item in _pesanan.entries)
            ListTile(
              title: Text(
                daftarProduk[item.key].nama,
                style: GoogleFonts.dmMono(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${rupiah.format(daftarProduk[item.key].harga)} / pcs',
                style: GoogleFonts.dmMono(fontSize: 16),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Kurangi Jumlah',
                    onPressed: () => _ubahJumlah(item.key, -1),
                    icon: Icon(LucideIcons.circleMinus),
                  ),
                  Text('${item.value}'),
                  IconButton(
                    tooltip: 'Tambah Jumlah',
                    onPressed: () => _ubahJumlah(item.key, 1),
                    icon: Icon(LucideIcons.circlePlus),
                  ),
                ],
              ),
            ),
          const Divider(),
          const SizedBox(height: 48),
          Padding(
            padding: EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Detail Transaksi',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Divider(height: 24, thickness: 1, color: Color(0xFFE5E5E5)),
                _barisDetail('Jumlah Pesanan', '$jumlahItem'),
                _barisDetail('Subtotal', rupiah.format(subtotal)),
                _barisDetail('Pajak', rupiah.format(pajak)),
                _barisDetail('Diskon', rupiah.format(diskon)),
                SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final jumlahGaris = (constraints.maxWidth / 8).floor();

                    return Row(
                      children: List.generate(
                        jumlahGaris,
                        (_) => Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: SizedBox(
                            width: 4,
                            height: 1,
                            child: ColoredBox(color: Color(0xFFE5E5E5)),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Total: ${rupiah.format(subtotal)}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _barisDetail(String label, String nilai, {bool tebal = false}) {
    const bold = TextStyle(fontWeight: FontWeight.bold);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: tebal ? bold : null)),
          Text(nilai, style: bold),
        ],
      ),
    );
  }
}
