
import 'package:material_ui/material_ui.dart';

import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/pages/entry_detail_page.dart';
import 'package:advanced_diary_app/pages/entry_editor_page.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class DiaryPage extends StatefulWidget {
  const DiaryPage({super.key});

  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  final AuthService _authService = AuthService();
  final DiaryRepository _repository = DiaryRepository();

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Future<void> _createEntry() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const EntryEditorPage(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Entry created successfully.'),
        ),
      );
    }
  }

  Future<void> _openEntry(DiaryEntry entry) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => EntryDetailPage(entry: entry),
      ),
    );
  }

  Future<void> _deleteEntry(DiaryEntry entry, String uid) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete entry?'),
        content: Text(
          'Are you sure you want to delete "${entry.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              'Delete',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await _repository.deleteEntry(uid, entry.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Entry deleted.')),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not delete entry: $error'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Widget _buildEntryCard(DiaryEntry entry, String uid) {
    final typography = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        title: Text(
          entry.title,
          style: typography.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_formatDate(entry.date)),
              const SizedBox(height: 4),
              Text('Feeling: ${entry.feeling}'),
            ],
          ),
        ),
        trailing: IconButton(
          tooltip: 'Delete entry',
          icon: Icon(
            Icons.delete_outline,
            color: colors.error,
          ),
          onPressed: () => _deleteEntry(entry, uid),
        ),
        onTap: () => _openEntry(entry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;
    final typography = Theme.of(context).textTheme;

    if (user == null) {
      return const Center(
        child: Text('No authenticated user found.'),
      );
    }

    return StreamBuilder<List<DiaryEntry>>(
      stream: _repository.getEntries(user.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Could not load diary entries:\n${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final entries = snapshot.data ?? [];

        if (entries.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.menu_book_outlined,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Your diary is empty.',
                    style: typography.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create your first entry and start writing.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _createEntry,
                    icon: const Icon(Icons.add),
                    label: const Text('New entry'),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Welcome, ${user.displayName ?? user.email ?? 'User'}',
              style: typography.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              '${entries.length} ${entries.length == 1 ? 'entry' : 'entries'}',
              style: typography.bodyMedium,
            ),
            const SizedBox(height: 24),
            ...entries.map(
              (entry) => _buildEntryCard(entry, user.uid),
            ),
          ],
        );
      },
    );
  }
}
