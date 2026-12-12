import 'package:material_ui/material_ui.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:table_calendar/table_calendar.dart';

import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/pages/entry_detail_page.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final DiaryRepository _repository = DiaryRepository();
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  bool _sameDate(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<DiaryEntry> _entriesForDay(List<DiaryEntry> entries, DateTime day) =>
      entries.where((entry) => _sameDate(entry.date, day)).toList()
        ..sort((a, b) => b.date.compareTo(a.date));

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  Future<void> _openEntry(DiaryEntry entry) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => EntryDetailPage(entry: entry)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    if (user == null) return const Center(child: Text('No authenticated user found.'));

    return StreamBuilder<List<DiaryEntry>>(
      stream: _repository.getEntries(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Could not load diary entries: ${snapshot.error}'));
        }
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final entries = snapshot.data!;
        final selectedEntries = _entriesForDay(entries, _selectedDay);

        return Material(
          child: Column(
            children: [
              legacy.Material(
                child: TableCalendar<DiaryEntry>(
                  firstDay: DateTime(2000),
                  lastDay: DateTime(2100),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => _sameDate(day, _selectedDay),
                  eventLoader: (day) => _entriesForDay(entries, day),
                  calendarFormat: CalendarFormat.month,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onPageChanged: (focusedDay) => _focusedDay = focusedDay,
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Entries for ${_formatDate(_selectedDay)}',
                        style: Theme.of(context).textTheme.titleMedium),
                    ),
                    Text('${selectedEntries.length}'),
                  ],
                ),
              ),
              Expanded(
                child: selectedEntries.isEmpty
                  ? const Center(child: Text('No entries for this date.'))
                  : ListView.builder(
                      itemCount: selectedEntries.length,
                      itemBuilder: (context, index) {
                        final entry = selectedEntries[index];
                        return ListTile(
                          leading: const Icon(Icons.menu_book_outlined),
                          title: Text(entry.title),
                          subtitle: Text(entry.feeling),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openEntry(entry),
                        );
                      },
                    ),
              ),
            ],
          )
          );
      },
    );
  }
}
