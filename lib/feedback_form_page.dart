import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'model/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  final Function(FeedbackItem) onFeedbackSubmitted;

  const FeedbackFormPage({
    super.key,
    required this.onFeedbackSubmitted,
  });

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _komentarController = TextEditingController();

  String _fakultas = 'Sains dan Teknologi';
  final Set<String> _selectedFasilitas = {};
  double _nilaiKepuasan = 3.0;
  String _jenisFeedback = 'Cukup';
  bool _setujuSyarat = false;

  final List<String> _fakultasOptions = [
    'Sains dan Teknologi',
    'Ekonomi Syariah',
    'Adab dan Humaniora',
    'Kedokteran',
    'Tarbiyah dan Keguruan',
    'Ushuludin',
    'Dakwah',
  ];

  final List<String> _fasilitasOptions = [
    'Perpustakaan',
    'Laboratorium',
    'Kantin',
    'Parkir',
    'WiFi Kampus',
    'Lapangan Olahraga',
  ];

  final List<String> _jenisFeedbackOptions = [
    'Sangat Buruk',
    'Buruk',
    'Cukup',
    'Baik',
    'Sangat Baik',
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _komentarController.dispose();
    super.dispose();
  }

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

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_setujuSyarat) {
      _showSyaratDialog();
      return;
    }

    if (_selectedFasilitas.isEmpty) {
      _showErrorSnackBar('Pilih minimal satu fasilitas yang dinilai');
      return;
    }

    final feedback = FeedbackItem(
      nama: _namaController.text.trim(),
      nim: _nimController.text.trim(),
      fakultas: _fakultas,
      fasilitas: _selectedFasilitas.toList(),
      nilai: _nilaiKepuasan,
      jenisFeedback: _jenisFeedback,
      setuju: _setujuSyarat,
      komentar: _komentarController.text.trim(),
    );

    widget.onFeedbackSubmitted(feedback);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Feedback berhasil tersimpan!'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context);
  }

  void _showSyaratDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded, size: 48, color: Colors.orange),
        title: const Text('Perhatian'),
        content: const Text(
          'Anda harus menyetujui syarat & ketentuan sebelum mengirim feedback.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback Mahasiswa'),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildSectionHeader('Informasi Mahasiswa', Icons.person),
            const SizedBox(height: 16),

            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Mahasiswa',
                hintText: 'Masukkan nama lengkap',
                prefixIcon: Icon(Icons.person_outline),
              ),
              textCapitalization: TextCapitalization.words,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama wajib diisi';
                }
                if (value.trim().length < 3) {
                  return 'Nama minimal 3 karakter';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _nimController,
              decoration: const InputDecoration(
                labelText: 'NIM',
                hintText: 'Masukkan NIM',
                prefixIcon: Icon(Icons.badge_outlined),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(15),
              ],
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'NIM wajib diisi';
                }
                if (value.trim().length < 5) {
                  return 'NIM minimal 5 digit';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _fakultas,
              decoration: const InputDecoration(
                labelText: 'Fakultas',
                prefixIcon: Icon(Icons.school_outlined),
              ),
              items: _fakultasOptions.map((fakultas) {
                return DropdownMenuItem(
                  value: fakultas,
                  child: Text(fakultas),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => _fakultas = value!);
              },
            ),

            const SizedBox(height: 32),

            _buildSectionHeader('Fasilitas yang Dinilai', Icons.location_city),
            const SizedBox(height: 8),

            ..._fasilitasOptions.map((fasilitas) {
              return CheckboxListTile(
                title: Text(fasilitas),
                value: _selectedFasilitas.contains(fasilitas),
                onChanged: (bool? checked) {
                  setState(() {
                    if (checked == true) {
                      _selectedFasilitas.add(fasilitas);
                    } else {
                      _selectedFasilitas.remove(fasilitas);
                    }
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }),

            const SizedBox(height: 32),

            _buildSectionHeader('Nilai Kepuasan', Icons.star),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tingkat Kepuasan:',
                          style: theme.textTheme.titleMedium,
                        ),
                        Chip(
                          label: Text(
                            _nilaiKepuasan.toStringAsFixed(1),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          backgroundColor: colorScheme.primaryContainer,
                        ),
                      ],
                    ),
                    Slider(
                      value: _nilaiKepuasan,
                      min: 1,
                      max: 5,
                      divisions: 8,
                      label: _nilaiKepuasan.toStringAsFixed(1),
                      onChanged: (value) {
                        setState(() => _nilaiKepuasan = value);
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('1.0', style: theme.textTheme.bodySmall),
                        Text('3.0', style: theme.textTheme.bodySmall),
                        Text('5.0', style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            _buildSectionHeader('Penilaian Feedback', Icons.feedback),
            const SizedBox(height: 8),

            ..._jenisFeedbackOptions.map((jenis) {
              return RadioListTile<String>(
                title: Row(
                  children: [
                    Icon(
                      _getFeedbackIcon(jenis),
                      color: _getFeedbackColor(jenis),
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(jenis),
                  ],
                ),
                value: jenis,
                groupValue: _jenisFeedback,
                onChanged: (value) {
                  setState(() => _jenisFeedback = value!);
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }),

            const SizedBox(height: 32),

            _buildSectionHeader('Komentar Tambahan', Icons.comment),
            const SizedBox(height: 16),

            TextFormField(
              controller: _komentarController,
              decoration: const InputDecoration(
                labelText: 'Komentar (Opsional)',
                hintText: 'Tulis komentar atau saran Anda...',
                alignLabelWithHint: true,
              ),
              maxLines: 4,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
            ),

            const SizedBox(height: 16),

            Card(
              color: colorScheme.secondaryContainer.withOpacity(0.3),
              child: SwitchListTile(
                title: const Text(
                  'Setuju Syarat & Ketentuan',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Saya menyetujui bahwa data ini akan digunakan untuk evaluasi kampus',
                ),
                value: _setujuSyarat,
                onChanged: (value) {
                  setState(() => _setujuSyarat = value);
                },
              ),
            ),

            const SizedBox(height: 32),

            FilledButton.icon(
              onPressed: _handleSubmit,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Feedback'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 24, color: Theme.of(context).colorScheme.primary),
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
}