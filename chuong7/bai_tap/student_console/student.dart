class Student {
  final int id;
  final String fullName;
  final String className;
  Student({required this.id, required this.fullName, required this.className});

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      id: map['studentId'],
      fullName: map['fullName'],
      className: map['className'],
    );
  }

  Map<String, Object?> toMap() {
    return {'studentId': id, 'fullName': fullName, 'className': className};
  }
}
