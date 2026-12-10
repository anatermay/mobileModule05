
import 'package:material_ui/material_ui.dart';

import 'package:advanced_diary_app/models/diary_entry.dart';

class EntryDetailPage extends StatelessWidget {
  final DiaryEntry entry;

  const EntryDetailPage({
    super.key,
    required this.entry,
  });

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Diary entry',
          style: typography.titleLarge,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                style: typography.headlineLarge,
              ),

              const SizedBox(height: 12),

              Text(
                _formatDate(entry.date),
                style: typography.bodySmall,
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colors.secondary,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FEELING',
                      style: typography.labelLarge,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      entry.feeling,
                      style: typography.titleLarge,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                'Your diary',
                style: typography.titleLarge,
              ),

              const SizedBox(height: 12),

              Text(
                entry.content,
                style: typography.bodyLarge,
              ),

              const SizedBox(height: 32),

              Divider(color: colors.secondary),

              const SizedBox(height: 12),

              Text(
                'Written by ${entry.email}',
                style: typography.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
