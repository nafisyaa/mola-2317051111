import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/todo_model.dart';
import '../widgets/navbar.dart';
import '../widgets/summary_box.dart';
import '../widgets/progress_card.dart';
import '../widgets/todo_item.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _controller = TextEditingController();
  final List<TodoModel> _todoList = [];

  String selectedCategory = 'Tugas';
  DateTime? selectedDateTime;
  int _selectedIndex = 0;

  // Mengatur indeks halaman aktif dari navbar
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Fungsi untuk memilih tanggal dan waktu tugas
  Future<void> _pickDateTime(StateSetter setDialogState) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        final combined = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );
        setDialogState(() => selectedDateTime = combined);
      }
    }
  }

  // input untuk menambahkan tugas baru
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Text("Tambah Tugas Baru"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Input judul tugas
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Judul Tugas',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Pilih tanggal dan waktu
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      selectedDateTime == null
                          ? 'Pilih tanggal & waktu'
                          : 'Dipilih: ${DateFormat('dd/MM/yyyy - HH:mm').format(selectedDateTime!)}',
                    ),
                    trailing: const Icon(Icons.calendar_today, color: Colors.deepPurple),
                    onTap: () => _pickDateTime(setDialogState),
                  ),
                  const SizedBox(height: 12),

                  // Pilih kategori tugas
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: const InputDecoration(labelText: 'Kategori'),
                    items: ['Tugas', 'Urgent', 'Personal', 'Kesehatan']
                        .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() => selectedCategory = value);
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: [
              // Tombol batal dan simpan tugas
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty && selectedDateTime != null) {
                    setState(() {
                      _todoList.add(
                        TodoModel(
                          title: _controller.text,
                          isDone: false,
                          time: DateFormat('dd/MM/yyyy - HH:mm').format(selectedDateTime!),
                          category: selectedCategory,
                        ),
                      );
                    });
                    _controller.clear();
                    selectedDateTime = null;
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255)),
                child: const Text("Simpan"),
              ),
            ],
          );
        });
      },
    );
  }

  // Menghapus tugas dari daftar
  void _deleteTask(TodoModel todo) {
    setState(() {
      _todoList.remove(todo);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Hitung total, selesai, dan tertunda
    int total = _todoList.length;
    int done = _todoList.where((t) => t.isDone).length;
    int pending = total - done;
    double progress = total == 0 ? 0 : (done / total);

    // Tampilan utama halaman dashboard
    return Scaffold(
      backgroundColor: Colors.white,

      // Tombol tambah tugas di pojok bawah
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: const Color(0xFF6A4CFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 6,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),

      // Navigasi bawah (navbar)
      bottomNavigationBar: Navbar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),

      // Isi konten dashboard
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Selamat Datang, Nafisya",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text("Ayo selesaikan tugas hari ini!",
                          style: TextStyle(fontSize: 14, color: Colors.grey)),
                    ],
                  ),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.deepPurple,
                    child: Text("N",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Ringkasan tugas
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SummaryBox(
                      label: "Total Tugas",
                      count: total,
                      icon: Icons.check_box_outlined,
                      color: Colors.blue,
                      bgColor: Colors.blue.shade50,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SummaryBox(
                      label: "Selesai",
                      count: done,
                      icon: Icons.check_circle,
                      color: Colors.green,
                      bgColor: Colors.green.shade50,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SummaryBox(
                      label: "Tertunda",
                      count: pending,
                      icon: Icons.access_time,
                      color: Colors.orange,
                      bgColor: Colors.orange.shade50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Progress harian
              ProgressCard(progress: progress),
              const SizedBox(height: 24),

              // Daftar tugas
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Tugas Hari Ini",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${_todoList.length} tugas",
                      style: const TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 16),

              // Tampilkan daftar tugas
              if (_todoList.isEmpty)
                const Center(
                    child: Text("Belum ada tugas",
                        style: TextStyle(color: Colors.grey)))
              else
                ..._todoList.map((todo) => TodoItem(
                      todo: todo,
                      onDelete: () => _deleteTask(todo),
                      onToggle: (val) {
                        setState(() {
                          todo.isDone = val;
                        });
                      },
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
