
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:advanced_diary_app/models/diary_entry.dart';

class DiaryRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reference to the authenticated user's entries.
  CollectionReference<Map<String, dynamic>> _entriesCollection(
    String uid,
  ) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('entries');
  }

  // CREATE: save a new diary entry.
  Future<String> createEntry(
    String uid,
    DiaryEntry entry,
  ) async {
    final document = await _entriesCollection(uid).add(
      entry.toMap(),
    );

    return document.id;
  }

  // READ: retrieve all entries in real time.
  Stream<List<DiaryEntry>> getEntries(String uid) {
    return _entriesCollection(uid)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((document) {
            return DiaryEntry.fromDocument(document);
          }).toList();
        });
  }

  // READ: retrieve one specific entry.
  Future<DiaryEntry?> getEntry(
    String uid,
    String entryId,
  ) async {
    final document = await _entriesCollection(uid)
        .doc(entryId)
        .get();

    if (!document.exists) {
      return null;
    }

    return DiaryEntry.fromDocument(document);
  }

  // DELETE: remove an entry.
  Future<void> deleteEntry(
    String uid,
    String entryId,
  ) async {
    await _entriesCollection(uid)
        .doc(entryId)
        .delete();
  }
}
