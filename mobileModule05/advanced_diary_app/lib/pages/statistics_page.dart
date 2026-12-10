import 'package:material_ui/material_ui.dart';
import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  Map<String, int> _counts(List<DiaryEntry> entries) {
    final result = <String, int>{};
    for (final entry in entries) {
      result.update(entry.feeling, (value) => value + 1, ifAbsent: () => 1);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    if (user == null) return const Center(child: Text('No authenticated user found.'));

    return StreamBuilder<List<DiaryEntry>>(
      stream: DiaryRepository().getEntries(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Could not load statistics: \${snapshot.error}'));
        }
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final entries = snapshot.data!;
        final counts = _counts(entries).entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Statistics', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.book_outlined),
                title: const Text('Total diary entries'),
                trailing: Text('\${entries.length}', style: Theme.of(context).textTheme.titleLarge),
              ),
            ),
            const SizedBox(height: 24),
            Text('Feelings', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            if (entries.isEmpty)
              const Text('Add diary entries to see your feelings statistics.')
            else
              ...counts.map((item) {
                final ratio = item.value / entries.length;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item.key),
                          Text('\${(ratio * 100).toStringAsFixed(1)}%'),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(value: ratio),
                    ],
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
