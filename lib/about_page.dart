// lib/about_page.dart

// Nama  : Farhan Arya Dwitama
// NIM   : [Ganti dengan NIM Anda]
// File ini berisi halaman statis 'Tentang Aplikasi'.

import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ======================================================= //
            // =====          INI ADALAH BAGIAN YANG DIUBAH        ===== //
            // ======================================================= //
            Image.asset(
              'assets/images/logo_uin.png', // Menggunakan gambar dari aset
              height: 120,
            ),
            const SizedBox(height: 20),

            Text(
              'UIN Sulthan Thaha Saifuddin Jambi',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            _buildInfoCard(
              context,
              title: 'Mata Kuliah',
              subtitle: 'Pemrograman Perangkat Bergerak (Mobile Programming)',
              icon: Icons.book,
            ),
            _buildInfoCard(
              context,
              title: 'Dosen Pengampu',
              subtitle: 'Ahmad Nasukha, S.Hum., M.S.I',
              icon: Icons.person,
            ),
            _buildInfoCard(
              context,
              title: 'Pengembang',
              subtitle: 'yusril ardi okiansyah',
              icon: Icons.code,
            ),
            _buildInfoCard(
              context,
              title: 'Tahun Akademik',
              subtitle: '2025/2026',
              icon: Icons.calendar_today,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali ke Beranda'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context,
      {required String title, required String subtitle, required IconData icon}) {
    return Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: ListTile(
            leading: Icon(icon, color: Theme.of(context).primaryColor),
            title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(subtitle),
            ),
        );
    }
}