import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/firestore_service.dart';

class ItemProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<Item> _items = [];

  List<Item> get items => _items;

  Stream<List<Item>> get itemsStream => _firestoreService.getItems();

  Future<void> addItem(Item item) async {
    await _firestoreService.addItem(item);
    notifyListeners();
  }

  Future<void> updateItem(Item item) async {
    await _firestoreService.updateItem(item);
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    await _firestoreService.deleteItem(id);
    notifyListeners();
  }
}
