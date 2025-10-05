import 'package:flutter/material.dart';

class SummaryBox extends StatelessWidget {
  final String label; // Label atau nama kategori (misalnya: Total, Selesai, Tertunda)
  final int count; // Jumlah tugas yang ditampilkan pada box
  final IconData icon; // Ikon yang menggambarkan kategori
  final Color color; // Warna utama untuk ikon dan teks angka
  final Color bgColor; // Warna latar belakang ikon

  const SummaryBox({
    super.key,
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    // Widget kotak ringkasan yang menampilkan jumlah tugas dan ikon kategori
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Baris angka dan ikon ringkasan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 14, color: color),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Label kategori tugas
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
