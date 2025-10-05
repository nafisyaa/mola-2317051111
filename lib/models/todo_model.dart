class TodoModel {
  String title;       // judul tugas 
  bool isDone;        // status tugas 
  String? time;       // waktu tugas 
  String? category;   // kategori tugas 

  TodoModel({
    required this.title,
    this.isDone = false,
    this.time,
    this.category,
  });
}
