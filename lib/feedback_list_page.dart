import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_detail_page.dart';

class FeedbackListPage extends StatefulWidget {
  final List<FeedbackItem> feedbackList;
  final Function(int) onDelete;

  const FeedbackListPage({
    super.key,
    required this.feedbackList,
    required this.onDelete,
  });

  @override
  State<FeedbackListPage> createState() => _FeedbackListPageState();
}

class _FeedbackListPageState extends State<FeedbackListPage> {
  Color _getFeedbackColor(String jenis) {
    switch (jenis) {
      case 'Sangat Buruk':
        return Colors.red.shade700;
      case 'Buruk':
        return Colors.orange.shade700;
      case 'Cukup':
        return Colors.amber.shade700;
      case 'Baik':
        return Colors.lightGreen.shade700;
      case 'Sangat Baik':
        return Colors.green.shade700;
      default:
        return Colors.grey;
    }
  }

  IconData _getFeedbackIcon(String jenis) {
    switch (jenis) {
      case 'Sangat Buruk':
        return Icons.sentiment_very_dissatisfied;
      case 'Buruk':
        return Icons.sentiment_dissatisfied;
      case 'Cukup':
        return Icons.sentiment_neutral;
      case 'Baik':
        return Icons.sentiment_satisfied;
      case 'Sangat Baik':
        return Icons.sentiment_very_satisfied;
      default:
        return Icons.help_outline;
    }
  }

  void _navigateToDetail(FeedbackItem item, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackDetailPage(
          item: item,
          onDelete: () {
            widget.onDelete(index);
            Navigator.pop(context);
            setState(() {});
          },
        ),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Feedback'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Chip(
                label: Text(
                  '${widget.feedbackList.length} Feedback',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                backgroundColor: colorScheme.primaryContainer,
              ),
            ),
          ),
        ],
      ),
      body: widget.feedbackList.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: widget.feedbackList.length,
        itemBuilder: (context, index) {
          final item = widget.feedbackList[index];
          final feedbackColor = _getFeedbackColor(item.jenisFeedback);
          final feedbackIcon = _getFeedbackIcon(item.jenisFeedback);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: InkWell(
              onTap: () => _navigateToDetail(item, index),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: feedbackColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        feedbackIcon,
                        color: feedbackColor,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.nama,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.fakultas,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: feedbackColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 14,
                                      color: feedbackColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      item.nilai.toStringAsFixed(1),
                                      style: TextStyle(
                                        color: feedbackColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  item.jenisFeedback,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: feedbackColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.chevron_right,
                      color: Colors.grey.shade400,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 120,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 24),
            Text(
              'Belum Ada Feedback',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Feedback yang Anda kirim akan muncul di sini',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}