// lib/feedback_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models/feedback_model.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});
  @override
  _FeedbackFormPageState createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();

  // Data Formulir
  String? _selectedFakultas;
  double _nilaiKepuasan = 3.0;
  String _jenisFeedback = 'Saran';
  bool _setujuSyarat = false;

  final List<Map<String, dynamic>> _fasilitas = [
    {'nama': 'Perpustakaan', 'checked': false, 'icon': Icons.local_library_outlined},
    {'nama': 'Kantin', 'checked': false, 'icon': Icons.restaurant_outlined},
    {'nama': 'Laboratorium', 'checked': false, 'icon': Icons.science_outlined},
    {'nama': 'Area Parkir', 'checked': false, 'icon': Icons.local_parking_outlined},
    {'nama': 'Wi-Fi Kampus', 'checked': false, 'icon': Icons.wifi_outlined},
  ];

  final List<String> _listFakultas = [
    'Sains dan Teknologi', 'Syariah', 'Tarbiyah dan Keguruan',
    'Ushuluddin dan Studi Agama', 'Ekonomi dan Bisnis Islam', 'Adab dan Humaniora',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  void _simpanFeedback() {
    if (!_formKey.currentState!.validate()) {
      _showErrorSnackBar('Harap lengkapi semua data yang diperlukan.');
      return;
    }

    final fasilitasTerpilih = _fasilitas.where((f) => f['checked'] as bool).map((f) => f['nama'] as String).toList();
    if (fasilitasTerpilih.isEmpty) {
      _showErrorSnackBar('Pilih minimal satu fasilitas yang dinilai.');
      return;
    }

    if (!_setujuSyarat) {
      _showErrorSnackBar('Anda harus menyetujui Syarat & Ketentuan.');
      return;
    }

    final feedbackBaru = FeedbackModel(
      nama: _namaController.text,
      nim: _nimController.text,
      fakultas: _selectedFakultas!,
      fasilitas: fasilitasTerpilih,
      nilaiKepuasan: _nilaiKepuasan,
      jenisFeedback: _jenisFeedback,
      setujuSyarat: _setujuSyarat,
    );
    Navigator.pop(context, feedbackBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulir Feedback')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 80.0),
          children: [
            // --- KARTU 1: INFORMASI MAHASISWA ---
            _buildFormCard(
              title: 'Informasi Mahasiswa',
              icon: Icons.person_search_outlined,
              children: [
                _buildTextField(
                  controller: _namaController,
                  label: 'Nama Mahasiswa',
                  icon: Icons.person_outline,
                  validator: (v) => v == null || v.isEmpty ? 'Nama wajib diisi' : null,
                ),
                _buildTextField(
                  controller: _nimController,
                  label: 'NIM',
                  icon: Icons.confirmation_number_outlined,
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || v.isEmpty ? 'NIM wajib diisi' : null,
                ),
                DropdownButtonFormField<String>(
                  value: _selectedFakultas,
                  decoration: _inputDecoration(
                      label: 'Fakultas',
                      icon: Icons.school_outlined,
                      isDropdown: true // Tambahan untuk Dropdown
                  ),
                  items: _listFakultas.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
                  onChanged: (v) => setState(() => _selectedFakultas = v),
                  validator: (v) => v == null ? 'Fakultas wajib dipilih' : null,
                ),
              ],
            ),

            // --- KARTU 2: FASILITAS YANG DINILAI ---
            _buildFormCard(
              title: 'Fasilitas yang Dinilai',
              icon: Icons.business_center_outlined,
              children: _fasilitas.map((item) {
                return CheckboxListTile(
                  title: Text(item['nama']),
                  value: item['checked'],
                  onChanged: (val) => setState(() => item['checked'] = val!),
                  secondary: Icon(item['icon']),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                );
              }).toList(),
            ),

            // --- KARTU 3: DETAIL PENILAIAN ---
            _buildFormCard(
              title: 'Detail Penilaian',
              icon: Icons.edit_note_outlined,
              children: [
                _buildSectionTitle('Tingkat Kepuasan Anda'),
                Row(
                  children: [
                    Icon(Icons.sentiment_very_dissatisfied, color: Colors.red.withOpacity(_nilaiKepuasan <= 2 ? 1.0 : 0.4)),
                    Expanded(
                      child: Slider(
                        value: _nilaiKepuasan,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: _nilaiKepuasan.round().toString(),
                        onChanged: (v) => setState(() => _nilaiKepuasan = v),
                      ),
                    ),
                    Icon(Icons.sentiment_very_satisfied, color: Colors.green.withOpacity(_nilaiKepuasan >= 4 ? 1.0 : 0.4)),
                  ],
                ),
                _buildSectionTitle('Jenis Feedback'),
                Wrap(
                  spacing: 8.0,
                  children: ['Saran', 'Keluhan', 'Apresiasi'].map((jenis) {
                    return ChoiceChip(
                      label: Text(jenis),
                      selected: _jenisFeedback == jenis,
                      onSelected: (selected) {
                        if (selected) setState(() => _jenisFeedback = jenis);
                      },
                      selectedColor: Theme.of(context).colorScheme.primaryContainer,
                      labelStyle: TextStyle(
                        color: _jenisFeedback == jenis ? Theme.of(context).colorScheme.onPrimaryContainer : null,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            // --- KARTU 4: PERSETUJUAN ---
            _buildFormCard(
              title: 'Persetujuan',
              icon: Icons.policy_outlined,
              children: [
                SwitchListTile(
                  title: const Text('Saya menyatakan bahwa data yang saya isi adalah benar dan dapat dipertanggungjawabkan.'),
                  value: _setujuSyarat,
                  onChanged: (v) => setState(() => _setujuSyarat = v),
                  tileColor: _setujuSyarat ? Colors.green.withOpacity(0.1) : null,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            icon: const Icon(Icons.save_as_outlined),
            label: const Text('SIMPAN FEEDBACK'),
            onPressed: _simpanFeedback,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard({required String title, required IconData icon, required List<Widget> children}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(height: 24, thickness: 1, indent: 40),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        decoration: _inputDecoration(label: label, icon: icon),
        keyboardType: keyboardType,
        inputFormatters: keyboardType == TextInputType.number ? [FilteringTextInputFormatter.digitsOnly] : [],
        validator: validator,
      ),
    );
  }

  // PENYESUAIAN DI SINI UNTUK TAMPILAN
  InputDecoration _inputDecoration({required String label, required IconData icon, bool isDropdown = false}) {
    // Di mode terang, kita beri warna latar manual karena tema global tidak lagi mengaturnya
    bool isLight = Theme.of(context).brightness == Brightness.light;
    Color? fillColor = isLight ? Colors.black.withOpacity(0.04) : null;

    return InputDecoration(
      labelText: label,
      prefixIcon: isDropdown ? null : Icon(icon), // Dropdown tidak butuh prefix icon jika sudah ada label
      filled: isLight, // Hanya mengisi warna di mode terang
      fillColor: fillColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        // Sembunyikan border jika ada warna isian agar lebih bersih
        borderSide: isLight ? BorderSide.none : const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: isLight ? BorderSide.none : const BorderSide(color: Colors.grey),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: Theme.of(context).colorScheme.error,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(10),
    ));
  }
}