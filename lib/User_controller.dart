import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );
  Stream<QuerySnapshot> streamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> createUser(String name, String description) async {
    await users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now(),
    });
  }
}
