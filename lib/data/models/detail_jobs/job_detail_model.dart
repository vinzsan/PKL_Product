class JobDetailModel {
  final String companyLogo;
  final String companyName;
  final String companyFullName;
  final String location;
  final String jobTitle;
  final String applicantCount;
  final String duration;

  const JobDetailModel({
    required this.companyLogo,
    required this.companyName,
    required this.companyFullName,
    required this.location,
    required this.jobTitle,
    required this.applicantCount,
    required this.duration,
  });

  factory JobDetailModel.fromJson(Map<String, dynamic> json) {
    return JobDetailModel(
      companyLogo: json['companyLogo'] ?? '',
      companyName: json['companyName'] ?? '',
      companyFullName: json['companyFullName'] ?? '',
      location: json['location'] ?? '',
      jobTitle: json['jobTitle'] ?? '',
      applicantCount: json['applicantCount'] ?? '',
      duration: json['duration'] ?? '',
    );
  }

  Map<String, String> toMap() {
    return {
      'companyLogo': companyLogo,
      'companyName': companyName,
      'companyFullName': companyFullName,
      'location': location,
      'jobTitle': jobTitle,
      'applicantCount': applicantCount,
      'duration': duration,
    };
  }
}