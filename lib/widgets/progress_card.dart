import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final double progress; // Persentase progress tugas yang sudah diselesaikan

  const ProgressCard({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    // Widget kartu yang menampilkan progress harian dalam bentuk teks dan progress bar
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
          const Text("Progress Hari Ini",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),

          // Menampilkan persentase progress tugas dalam bentuk teks
          Text(
            "Kamu sudah menyelesaikan ${(progress * 100).toStringAsFixed(0)}% tugas!",
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 10),

          // Menampilkan progress bar berdasarkan nilai progress
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
