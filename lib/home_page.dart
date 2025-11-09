import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<FeedbackItem> _feedbackList = [];

  void _removeFeedback(int index) {
    setState(() {
      _feedbackList.removeAt(index);
    });
  }

  void _navigateToFeedbackForm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackFormPage(
          onFeedbackSubmitted: (feedback) {
            setState(() {
              _feedbackList.add(feedback);
            });
          },
        ),
      ),
    );
  }

  void _navigateToFeedbackList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackListPage(
          feedbackList: _feedbackList,
          onDelete: _removeFeedback,
        ),
      ),
    );
  }

  void _navigateToAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback Campus'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 32),

              // App Logo
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/uin_logo.png',
                  height: 80,
                  width: 80,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.school,
                      size: 80,
                      color: colorScheme.primary,
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // App Title
              Text(
                'Flutter Campus Feedback',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Sampaikan feedback Anda untuk kampus yang lebih baik',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // Main Action Buttons
              _MenuButton(
                icon: Icons.rate_review,
                label: 'Formulir Feedback Mahasiswa',
                onPressed: _navigateToFeedbackForm,
                color: colorScheme.primary,
              ),

              const SizedBox(height: 16),

              if (_feedbackList.isNotEmpty)
                _MenuButton(
                  icon: Icons.list_alt,
                  label: 'Daftar Feedback',
                  onPressed: _navigateToFeedbackList,
                  color: colorScheme.secondary,
                  badge: _feedbackList.length.toString(),
                ),

              const SizedBox(height: 16),

              _MenuButton(
                icon: Icons.info_outline,
                label: 'Profil Aplikasi / Tentang Kami',
                onPressed: _navigateToAbout,
                color: colorScheme.tertiary,
              ),

              const SizedBox(height: 48),

              // Motivational Quote
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colorScheme.outline.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.format_quote,
                      color: colorScheme.primary,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Coding adalah seni memecahkan masalah dengan logika dan kreativitas.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color color;
  final String? badge;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.color,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        ),
        child: Row(
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (badge != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge!,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}