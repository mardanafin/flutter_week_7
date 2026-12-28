import 'package:flutter/material.dart';
import 'package:flutter_sesi_5/pages/cashier.dart';
import 'package:flutter_sesi_5/pages/history.dart';
import 'package:flutter_sesi_5/pages/home.dart';
import 'package:flutter_sesi_5/pages/profil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.name, required this.email});

  final String name;
  final String email;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  Widget get pages {
    switch (_currentIndex) {
      case 0:
        return HomePage();
      case 1:
        return CashierPage();
      case 2:
        return HistoryPage();
      case 3:
        return ProfilPage(name: widget.name, email: widget.email);
      default:
        return HomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(LucideIcons.house), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.shoppingCart),
            label: 'Kasir',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.receipt),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.user),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
