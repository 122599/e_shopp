class Item {
  String? id;
  String title;
  String description;

  Item({this.id, required this.title, required this.description});

  Map<String, dynamic> toMap() {
    return {'title': title, 'description': description};
  }

  factory Item.fromMap(Map<String, dynamic> map, String id) {
    return Item(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
    );
  }
}
