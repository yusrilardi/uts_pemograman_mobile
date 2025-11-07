// lib/models/feedback_model.dart

// Kelas ini berfungsi sebagai blueprint untuk setiap data feedback yang dibuat.
class FeedbackModel {
  // 1. Deklarasi Properti (Variabel)
  // Setiap properti merepresentasikan satu bagian data dari form.
  // Tipe datanya disesuaikan dengan input dari form.
  String nama;
  String nim;
  String fakultas;
  List<String> fasilitas; // Menggunakan List<String> karena bisa memilih lebih dari satu.
  double nilaiKepuasan;    // Menggunakan double untuk nilai dari Slider.
  String jenisFeedback;
  bool setujuSyarat;       // Menggunakan bool untuk nilai dari Switch (true/false).

  // 2. Konstruktor (Constructor)
  // Konstruktor ini digunakan untuk membuat objek baru dari kelas FeedbackModel.
  // Kata kunci 'required' memastikan bahwa semua nilai ini harus diisi saat
  // sebuah objek FeedbackModel dibuat, mencegah adanya data yang kosong (null).
  FeedbackModel({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitas,
    required this.nilaiKepuasan,
    required this.jenisFeedback,
    required this.setujuSyarat,
  });
}