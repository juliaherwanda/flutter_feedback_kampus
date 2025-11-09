import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem item;
  final VoidCallback onDelete;

  const FeedbackDetailPage({
    super.key,
    required this.item,
    required this.onDelete,
  });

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

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.delete_forever,
          size: 48,
          color: Colors.red,
        ),
        title: const Text('Konfirmasi Hapus'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus feedback ini? Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              onDelete();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Feedback berhasil dihapus'),
                    ],
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final feedbackColor = _getFeedbackColor(item.jenisFeedback);
    final feedbackIcon = _getFeedbackIcon(item.jenisFeedback);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Feedback'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _showDeleteConfirmation(context),
            tooltip: 'Hapus feedback',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    feedbackColor.withOpacity(0.1),
                    feedbackColor.withOpacity(0.05),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: feedbackColor.withOpacity(0.3),
                          blurRadius: 16,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(
                      feedbackIcon,
                      size: 48,
                      color: feedbackColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item.nama,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(
                      item.jenisFeedback,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: feedbackColor,
                    labelStyle: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(
                    context,
                    'Informasi Mahasiswa',
                    Icons.person,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    context,
                    [
                      _InfoRow(
                        icon: Icons.badge,
                        label: 'NIM',
                        value: item.nim,
                      ),
                      _InfoRow(
                        icon: Icons.school,
                        label: 'Fakultas',
                        value: item.fakultas,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  _buildSectionHeader(
                    context,
                    'Penilaian',
                    Icons.assessment,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    context,
                    [
                      _InfoRow(
                        icon: Icons.star,
                        label: 'Nilai Kepuasan',
                        value: '${item.nilai.toStringAsFixed(1)} / 5.0',
                        valueColor: feedbackColor,
                      ),
                      _InfoRow(
                        icon: Icons.label,
                        label: 'Kategori',
                        value: item.labelNilai,
                        valueColor: feedbackColor,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  _buildSectionHeader(
                    context,
                    'Fasilitas yang Dinilai',
                    Icons.location_city,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: item.fasilitas.map((fasilitas) {
                          return Chip(
                            avatar: CircleAvatar(
                              backgroundColor: colorScheme.primary,
                              child: const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                            label: Text(fasilitas),
                            backgroundColor: colorScheme.primaryContainer,
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (item.komentar.isNotEmpty) ...[
                    _buildSectionHeader(
                      context,
                      'Komentar Tambahan',
                      Icons.comment,
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.format_quote,
                              color: Colors.grey.shade400,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item.komentar,
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  _buildSectionHeader(
                    context,
                    'Status',
                    Icons.check_circle,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    color: Colors.green.shade50,
                    child: ListTile(
                      leading: Icon(
                        Icons.verified,
                        color: Colors.green.shade700,
                      ),
                      title: const Text(
                        'Syarat & Ketentuan',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        item.setuju ? 'Disetujui' : 'Tidak Disetujui',
                      ),
                      trailing: Icon(
                        item.setuju ? Icons.check_circle : Icons.cancel,
                        color: item.setuju ? Colors.green : Colors.red,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Kembali'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _showDeleteConfirmation(context),
                          icon: const Icon(Icons.delete),
                          label: const Text('Hapus'),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.red,
                            padding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
      BuildContext context,
      String title,
      IconData icon,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 24,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(BuildContext context, List<_InfoRow> rows) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: rows.map((row) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    row.icon,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Text(
                      row.label,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      row.value,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: row.valueColor,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _InfoRow {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });
}