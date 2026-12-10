
import 'package:cloud_firestore/cloud_firestore.dart';

class DiaryEntry {
  final String id;
  final String email;
  final DateTime date;
  final String title;
  final String feeling;
  final String content;

  const DiaryEntry({
    required this.id,
    required this.email,
    required this.date,
    required this.title,
    required this.feeling,
    required this.content,
  });

  // Convert a Firestore document into a DiaryEntry.
  factory DiaryEntry.fromDocument(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data()!;

    return DiaryEntry(
      id: document.id,
      email: data['email'] as String,
      date: (data['date'] as Timestamp).toDate(),
      title: data['title'] as String,
      feeling: data['feeling'] as String,
      content: data['content'] as String,
    );
  }

  // Convert a DiaryEntry into a Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'date': Timestamp.fromDate(date),
      'title': title,
      'feeling': feeling,
      'content': content,
    };
  }
}
