import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/transaction_item.dart';

class TransactionService {
  // users/{uid}/transactions
  CollectionReference<Map<String, dynamic>> get _col {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('transactions');
  }

  // a live list: updates by itself when the data changes
  Stream<List<TransactionItem>> watch() {
    return _col
        .orderBy('date', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((d) => TransactionItem.fromMap(d.id, d.data()))
              .toList(),
        );
  }

  Future<void> add(TransactionItem item) => _col.add(item.toMap());

  Future<void> delete(String id) => _col.doc(id).delete();
}
