class Category {
  final int id;
  final String name;
  final String description;
  Category({required this.id, required this.name, required this.description});

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['categoryId'],
      name: map['categoryName'],
      description: map['description'],
    );
  }

  Map<String, Object?> toMap() {
    return {'categoryId': id, 'categoryName': name, 'description': description};
  }
}
