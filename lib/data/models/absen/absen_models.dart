class AbsenModel {
  final String id;
  final String imageUrl;
  final String deskripsi;

  const AbsenModel({
    required this.id,
    required this.imageUrl,
    required this.deskripsi,
  });

  AbsenModel copyWith({
    String? id,
    String? imageUrl,
    String? deskripsi,
  }) {
    return AbsenModel(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      deskripsi: deskripsi ?? this.deskripsi,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'deskripsi': deskripsi,
    };
  }

  factory AbsenModel.fromMap(Map<String, dynamic> map) {
    return AbsenModel(
      id: map['id'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      deskripsi: map['deskripsi'] ?? '',
    );
  }
}

class AbsensiHistory {
  final String date;
  final String time;
  final bool isLate;
  final String? status;

  AbsensiHistory({
    required this.date,
    required this.time,
    this.isLate = false,
    this.status,
  });
}