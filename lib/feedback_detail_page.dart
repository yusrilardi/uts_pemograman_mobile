// lib/feedback_detail_page.dart
import 'package:flutter/material.dart';
import 'models/feedback_model.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackModel feedback;
  final VoidCallback onDelete;

  const FeedbackDetailPage({
    super.key,
    required this.feedback,
    required this.onDelete,
  });

  // Fungsi untuk menampilkan dialog konfirmasi hapus
  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Apakah Anda yakin ingin menghapus feedback ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: onDelete, // Panggil fungsi hapus dari halaman list
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Feedback'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  _buildDetailItem('Nama Mahasiswa', feedback.nama, Icons.person),
                  _buildDetailItem('NIM', feedback.nim, Icons.confirmation_number),
                  _buildDetailItem('Fakultas', feedback.fakultas, Icons.school),
                  _buildDetailItem(
                      'Jenis Feedback', feedback.jenisFeedback, Icons.comment),
                  _buildDetailItem(
                      'Nilai Kepuasan',
                      '${feedback.nilaiKepuasan.toStringAsFixed(1)} / 5.0',
                      Icons.star),
                  _buildDetailItem('Fasilitas yang Dinilai',
                      feedback.fasilitas.join(', '), Icons.business_center),
                  _buildDetailItem('Persetujuan S&K',
                      feedback.setujuSyarat ? 'Setuju' : 'Tidak Setuju', Icons.policy),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Tombol Kembali dan Hapus
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Theme.of(context).primaryColor),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.delete_forever),
                    label: const Text('Hapus'),
                    onPressed: () => _showDeleteConfirmation(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk menampilkan item detail
  Widget _buildDetailItem(String title, String value, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Icon(icon, size: 28, color: Colors.green[700]),
        title: Text(title,
            style:
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle:
        Text(value, style: const TextStyle(fontSize: 16, height: 1.4)),
      ),
    );
  }
}