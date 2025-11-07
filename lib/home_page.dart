// lib/home_page.dart
import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import 'models/feedback_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<FeedbackModel> _feedbackData = [];

  void _navigateToForm() async {
    final result = await Navigator.push<FeedbackModel>(
      context,
      MaterialPageRoute(builder: (context) => const FeedbackFormPage()),
    );
    if (result != null && mounted) {
      setState(() => _feedbackData.add(result));
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Feedback berhasil disimpan!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ));
    }
  }

  void _navigateToList() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FeedbackListPage(feedbackList: _feedbackData)),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kampus Feedback'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset("assets/images/flutter_logo.png", height: 80),
              const SizedBox(height: 16),
              Text(
                'Aplikasi Feedback Kampus',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                'UIN Sulthan Thaha Saifuddin Jambi',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              // Tombol 1: Isi Formulir Feedback
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.edit_document),
                  label: const Text('Isi Formulir Feedback'),
                  onPressed: _navigateToForm,
                ),
              ),
              const SizedBox(height: 16),

              // Tombol 2: Lihat Daftar Feedback
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.list_alt),
                  label: const Text('Lihat Daftar Feedback'),
                  onPressed: _feedbackData.isEmpty ? null : _navigateToList,
                ),
              ),
              const SizedBox(height: 16),

              // Tombol 3: Tentang Aplikasi
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Tentang Aplikasi'),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutPage())),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  '“Coding adalah seni memecahkan masalah dengan logika dan kreativitas.”',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}