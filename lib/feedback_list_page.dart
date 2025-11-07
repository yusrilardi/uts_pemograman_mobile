// lib/feedback_list_page.dart
import 'package:flutter/material.dart';
import 'models/feedback_model.dart';
import 'feedback_detail_page.dart';

class FeedbackListPage extends StatefulWidget {
  final List<FeedbackModel> feedbackList;
  const FeedbackListPage({super.key, required this.feedbackList});
  @override
  _FeedbackListPageState createState() => _FeedbackListPageState();
}

class _FeedbackListPageState extends State<FeedbackListPage> {
  void _hapusFeedback(FeedbackModel feedback) {
    setState(() => widget.feedbackList.remove(feedback));
    Navigator.pop(context); // Kembali dari detail page
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..removeCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Feedback berhasil dihapus'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ));
    }
  }

  void _navigateToDetail(FeedbackModel feedback) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FeedbackDetailPage(feedback: feedback, onDelete: () => _hapusFeedback(feedback))),
    );
    setState(() {});
  }

  Map<String, dynamic> _getFeedbackType(String jenis) {
    switch (jenis) {
      case 'Apresiasi':
        return {'icon': Icons.thumb_up_alt, 'color': Colors.blue.shade600};
      case 'Keluhan':
        return {'icon': Icons.thumb_down_alt, 'color': Colors.red.shade600};
      case 'Saran':
      default:
        return {'icon': Icons.lightbulb, 'color': Colors.orange.shade700};
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Feedback')),
      body: widget.feedbackList.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text('Belum ada feedback yang tersimpan.', style: TextStyle(fontSize: 18, color: Colors.grey)),
          ],
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: widget.feedbackList.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final feedback = widget.feedbackList[index];
          final feedbackType = _getFeedbackType(feedback.jenisFeedback);
          return Card(
            elevation: 2,
            clipBehavior: Clip.antiAlias, // Mencegah efek visual meluber
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              leading: CircleAvatar(
                backgroundColor: (feedbackType['color'] as Color).withOpacity(0.15),
                child: Icon(feedbackType['icon'], color: feedbackType['color']),
              ),
              title: Text(feedback.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(feedback.fakultas),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_rounded, color: Colors.amber.shade600, size: 22),
                  const SizedBox(width: 4),
                  Text(feedback.nilaiKepuasan.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              onTap: () => _navigateToDetail(feedback),
            ),
          );
        },
      ),
    );
  }
}