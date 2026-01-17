import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';

class FirestoreService {
  final CollectionReference _itemsCollection = FirebaseFirestore.instance
      .collection('joomia');

  Future<void> addItem(Item item) async {
    await _itemsCollection.add(item.toMap());
  }

  Stream<List<Item>> getItems() {
    return _itemsCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Item.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  Future<void> updateItem(Item item) async {
    await _itemsCollection.doc(item.id).update(item.toMap());
  }

  Future<void> deleteItem(String id) async {
    await _itemsCollection.doc(id).delete();
  }
}
