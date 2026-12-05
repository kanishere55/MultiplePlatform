class Category {
  final int id;
  final String name;
  final String description;
  Category({required this.id, required this.name, required this.description});

  //JSON (Map) nhận từ API -> đối tượng Category
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['categoryId'],
      name: json['categoryName'],
      description: json['description'],
    );
  }

  //Đối tượng Category -> Map để jsonEncode gửi lên API
  Map<String, Object> toMap() {
    return {'categoryId': id, 'categoryName': name, 'description': description};
  }
}
