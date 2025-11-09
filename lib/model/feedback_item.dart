class FeedbackItem {
  final String nama;
  final String nim;
  final String fakultas;
  final List<String> fasilitas;
  final double nilai;
  final String jenisFeedback;
  final bool setuju;
  final String komentar;

  FeedbackItem({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitas,
    required this.nilai,
    required this.jenisFeedback,
    required this.setuju,
    this.komentar = '',
  });

  String get labelNilai {
    if (nilai <= 1.5) return 'Sangat Buruk';
    if (nilai <= 2.5) return 'Buruk';
    if (nilai <= 3.5) return 'Cukup';
    if (nilai <= 4.5) return 'Baik';
    return 'Sangat Baik';
  }
}