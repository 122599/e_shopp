class Item {
  String? id;
  String title;
  String description;
  double price;
  int quantity;
  String imageUrl;

  Item({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map, String id) {
    return Item(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      quantity: (map['quantity'] ?? 0) as int,
      imageUrl: map['imageUrl'] ?? '',
    );
  }
}
