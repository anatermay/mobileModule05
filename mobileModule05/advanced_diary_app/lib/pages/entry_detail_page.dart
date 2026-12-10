import 'package:material_ui/material_ui.dart';
import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class EntryDetailPage extends StatelessWidget {
  final DiaryEntry entry;
  const EntryDetailPage({super.key, required this.entry});

  String _formatDate(DateTime date) =>
      '\${date.day.toString().padLeft(2, '0')}/\${date.month.toString().padLeft(2, '0')}/\${date.year}';

  Future<void> _deleteEntry(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete entry'),
        content: const Text('Are you sure you want to delete this diary entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final user = AuthService().currentUser;
    if (user == null) return;
    try {
      await DiaryRepository().deleteEntry(user.uid, entry.id);
      if (context.mounted) Navigator.pop(context);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not delete entry: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Diary entry', style: typography.titleLarge),
        actions: [
          IconButton(
            tooltip: 'Delete entry',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteEntry(context),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.title, style: typography.headlineLarge),
              const SizedBox(height: 12),
              Text(_formatDate(entry.date), style: typography.bodySmall),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colors.secondary),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('FEELING', style: typography.labelLarge),
                    const SizedBox(height: 8),
                    Text(entry.feeling, style: typography.titleLarge),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text('Your diary', style: typography.titleLarge),
              const SizedBox(height: 12),
              Text(entry.content, style: typography.bodyLarge),
              const SizedBox(height: 32),
              Divider(color: colors.secondary),
              const SizedBox(height: 12),
              Text('Written by \${entry.email}', style: typography.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
