import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final int currentIndex; // Menyimpan indeks item navbar yang sedang aktif
  final Function(int) onTap; // Callback saat salah satu item navbar diklik

  const Navbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Widget BottomNavigationBar yang menampilkan 4 menu utama aplikasi
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: Colors.deepPurple, // Warna ikon aktif
      unselectedItemColor: Colors.grey, // Warna ikon tidak aktif
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed, 
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
        BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline), label: "Tugas"),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Kalender"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
      ],
    );
  }
}
