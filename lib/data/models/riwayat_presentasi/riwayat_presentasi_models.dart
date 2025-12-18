class RiwayatPresentasiModel {
  final String project;
  final String date;
  final String time;
  final String method; // Online / Offline
  final String location;
  final String status; // Dijadwalkan / Selesai

  const RiwayatPresentasiModel({
    required this.project,
    required this.date,
    required this.time,
    required this.method,
    required this.location,
    required this.status,
  });

  RiwayatPresentasiModel copyWith({
    String? project,
    String? date,
    String? time,
    String? method,
    String? location,
    String? status,
  }) {
    return RiwayatPresentasiModel(
      project: project ?? this.project,
      date: date ?? this.date,
      time: time ?? this.time,
      method: method ?? this.method,
      location: location ?? this.location,
      status: status ?? this.status,
    );
  }
}
