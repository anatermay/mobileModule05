
import 'package:cloud_firestore/cloud_firestore.dart';

class UserPreferences {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _preferencesDocument(
    String uid,
  ) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('settings')
        .doc('preferences');
  }

  Future<String?> getAppearance(String uid) async {
    final document = await _preferencesDocument(uid).get();

    if (!document.exists) return null;

    return document.data()?['appearance'] as String?;
  }

  Future<void> saveAppearance(
    String uid,
    String appearance,
  ) async {
    await _preferencesDocument(uid).set(
      {
        'appearance': appearance,
      },
      SetOptions(merge: true),
    );
  }
}
