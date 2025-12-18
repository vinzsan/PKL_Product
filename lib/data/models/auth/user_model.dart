class UserModel {
  final String? id;
  final String? email;
  final String? name;
  final String? role;
  final String? telepon;
  final String? alamat;
  final String? jenisKelamin;
  final String? tempatLahir;
  final String? tanggalLahir;
  final String? nomorIdentitas;
  final String? sekolah;
  final String? jurusan;
  final String? profilePhoto;
  final String? cv;
  final String? createdAt;
  final String? updatedAt;

  UserModel({
    this.id,
    this.email,
    this.name,
    this.role,
    this.telepon,
    this.alamat,
    this.jenisKelamin,
    this.tempatLahir,
    this.tanggalLahir,
    this.nomorIdentitas,
    this.sekolah,
    this.jurusan,
    this.profilePhoto,
    this.cv,
    this.createdAt,
    this.updatedAt,
  });

  // ✅✅✅ FIXED: Parse foto array dari API response ✅✅✅
  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Parse foto array untuk mendapatkan profile photo dan CV
    String? profilePhotoPath;
    String? cvPath;
    
    if (json['foto'] != null && json['foto'] is List) {
      List<dynamic> fotoList = json['foto'];
      
      for (var foto in fotoList) {
        if (foto is Map<String, dynamic>) {
          String? type = foto['type'] as String?;
          String? path = foto['path'] as String?;
          
          if (type == 'profile' && path != null) {
            profilePhotoPath = path;
          } else if (type == 'cv' && path != null) {
            cvPath = path;
          }
        }
      }
    }
    
    return UserModel(
      id: json['id'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String? ?? json['nama'] as String?,
      role: json['role'] as String?,
      telepon: json['telepon'] as String?,
      alamat: json['alamat'] as String?,
      jenisKelamin: json['jenis_kelamin'] as String?,
      tempatLahir: json['tempat_lahir'] as String?,
      tanggalLahir: json['tanggal_lahir'] as String?,
      nomorIdentitas: json['nomor_identitas'] as String?,
      sekolah: json['sekolah'] as String?,
      jurusan: json['jurusan'] as String?,
      // Prioritas: foto array > direct field
      profilePhoto: profilePhotoPath ?? 
                   json['profile'] as String? ?? 
                   json['profile_photo'] as String?,
      cv: cvPath ?? json['cv'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'nama': name, // Include both for compatibility
      'role': role,
      'telepon': telepon,
      'alamat': alamat,
      'jenis_kelamin': jenisKelamin,
      'tempat_lahir': tempatLahir,
      'tanggal_lahir': tanggalLahir,
      'nomor_identitas': nomorIdentitas,
      'sekolah': sekolah,
      'jurusan': jurusan,
      'profile': profilePhoto,
      'profile_photo': profilePhoto,
      'cv': cv,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // Helper methods
  bool get isPending => role == 'pending';
  bool get isApproved => role == 'approved' || role == 'siswa' || role == 'peserta';
  bool get isSuperAdmin => role == 'superadmin';
  bool get isAdmin => role == 'admin';
  bool get isMentor => role == 'mentor';
  bool get isPerusahaan => role == 'perusahaan';
  
  // ✅ NEW: Helper untuk full URL profile photo
  String? getProfilePhotoUrl(String baseUrl) {
    if (profilePhoto == null || profilePhoto!.isEmpty) {
      return null;
    }
    
    // Jika sudah full URL
    if (profilePhoto!.startsWith('http')) {
      return profilePhoto;
    }
    
    // Jika relative path, tambahkan base URL
    return '$baseUrl/storage/$profilePhoto';
  }
  
  // ✅ NEW: Helper untuk full URL CV
  String? getCvUrl(String baseUrl) {
    if (cv == null || cv!.isEmpty) {
      return null;
    }
    
    // Jika sudah full URL
    if (cv!.startsWith('http')) {
      return cv;
    }
    
    // Jika relative path, tambahkan base URL
    return '$baseUrl/storage/$cv';
  }
  
  // Copy with method untuk update
  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? role,
    String? telepon,
    String? alamat,
    String? jenisKelamin,
    String? tempatLahir,
    String? tanggalLahir,
    String? nomorIdentitas,
    String? sekolah,
    String? jurusan,
    String? profilePhoto,
    String? cv,
    String? createdAt,
    String? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      telepon: telepon ?? this.telepon,
      alamat: alamat ?? this.alamat,
      jenisKelamin: jenisKelamin ?? this.jenisKelamin,
      tempatLahir: tempatLahir ?? this.tempatLahir,
      tanggalLahir: tanggalLahir ?? this.tanggalLahir,
      nomorIdentitas: nomorIdentitas ?? this.nomorIdentitas,
      sekolah: sekolah ?? this.sekolah,
      jurusan: jurusan ?? this.jurusan,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      cv: cv ?? this.cv,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}