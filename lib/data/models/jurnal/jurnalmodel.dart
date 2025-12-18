class JournalModel {
  final String? id;
  final String title;
  final String description;
  final String date;
  final String status;
  final String? filePath;

  JournalModel({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    this.filePath,
  });

  // Convert from map
  factory JournalModel.fromMap(Map<String, dynamic> map) {
    return JournalModel(
      id: map['id'] as String?,
      title: map['title'] ?? map['name'] ?? '',
      description: map['description'] ?? map['deskripsi'] ?? '',
      date: map['date'] ?? '',
      status: map['status'] ?? '',
      filePath: map['filePath'] as String?,
    );
  }

  // Convert to map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'status': status,
      'filePath': filePath,
    };
  }

  // Copy with method
  JournalModel copyWith({
    String? id,
    String? title,
    String? description,
    String? date,
    String? status,
    String? filePath,
  }) {
    return JournalModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      status: status ?? this.status,
      filePath: filePath ?? this.filePath,
    );
  }
}