import 'package:flutter/material.dart';
import '../models/todo_model.dart';

// Widget untuk menampilkan satu item tugas di daftar to-do
class TodoItem extends StatelessWidget {
  final TodoModel todo; // Model data berisi judul, waktu, kategori, dan status
  final VoidCallback onDelete; // Fungsi untuk menghapus tugas
  final Function(bool) onToggle; // Fungsi untuk mengubah status selesai (isDone)

  const TodoItem({
    super.key,
    required this.todo,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    // Desain tampilan setiap tugas dalam bentuk card sederhana
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          // Checkbox untuk menandai tugas selesai atau belum
          Checkbox(
            value: todo.isDone,
            onChanged: (value) {
              if (value != null) onToggle(value); // Panggil fungsi ubah status
            },
          ),
          const SizedBox(width: 8),

          // Bagian teks berisi judul, waktu, dan kategori tugas
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  todo.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    decoration:
                        todo.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      todo.time ?? "",
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        todo.category ?? "",
                        style:
                            const TextStyle(fontSize: 12, color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tombol untuk menghapus tugas dari daftar
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }
}
