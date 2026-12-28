import 'package:flutter/material.dart';
import 'package:flutter_sesi_5/colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CardProduct extends StatelessWidget {
  const CardProduct({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.jumlah,
    required this.onTambah,
    required this.onKurang,
  });

  final int jumlah;
  final VoidCallback onTambah;
  final VoidCallback onKurang;

  final String nama;
  final int harga;
  final String gambar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary.withValues(alpha: .3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.secondary),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(gambar, fit: BoxFit.cover),
              ),
            ),
          ),
          Text(
            nama,
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            NumberFormat.currency(
              locale: 'id',
              symbol: 'Rp',
              decimalDigits: 0,
            ).format(harga),
            style: GoogleFonts.inter(fontSize: 20),
          ),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: jumlah == 0
                ? OutlinedButton(
                    onPressed: onTambah,
                    child: const Text('Tambah'),
                  )
                : DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F1F3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        IconButton.outlined(
                          onPressed: onKurang,
                          icon: const Icon(LucideIcons.trash),
                          tooltip: 'Kurangi jumlah',
                        ),
                        Expanded(
                          child: Text(
                            '$jumlah',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton.filled(
                          onPressed: onTambah,
                          icon: const Icon(LucideIcons.circlePlus),
                          tooltip: 'Tambah jumlah',
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
