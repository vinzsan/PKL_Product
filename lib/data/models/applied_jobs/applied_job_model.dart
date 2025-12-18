import 'package:flutter/material.dart';

class AppliedJobModel {
  final String id;
  final String jobId;
  final String companyLogo;
  final String companyName;
  final String companyFullName;
  final String location;
  final String jobTitle;
  final String applicantCount;
  final String duration;
  final String status; // Applied, Under Review, Approved, Interview, Rejected
  final String appliedDate;
  final DateTime? appliedAt;
  
  // Additional fields untuk match Figma design
  final String? description;
  final String? experience;
  final String? workType; // Remote, On-site, Hybrid
  final String? salary;

  const AppliedJobModel({
    required this.id,
    required this.jobId,
    required this.companyLogo,
    required this.companyName,
    required this.companyFullName,
    required this.location,
    required this.jobTitle,
    required this.applicantCount,
    required this.duration,
    required this.status,
    required this.appliedDate,
    this.appliedAt,
    this.description,
    this.experience,
    this.workType,
    this.salary,
  });

  // From JSON
  factory AppliedJobModel.fromJson(Map<String, dynamic> json) {
    return AppliedJobModel(
      id: json['id']?.toString() ?? '',
      jobId: json['job_id']?.toString() ?? '',
      companyLogo: json['company_logo'] ?? '',
      companyName: json['company_name'] ?? '',
      companyFullName: json['company_full_name'] ?? '',
      location: json['location'] ?? '',
      jobTitle: json['job_title'] ?? '',
      applicantCount: json['applicant_count'] ?? '',
      duration: json['duration'] ?? '',
      status: json['status'] ?? 'Applied',
      appliedDate: json['applied_date'] ?? '',
      appliedAt: json['applied_at'] != null 
          ? DateTime.parse(json['applied_at']) 
          : null,
      description: json['description'],
      experience: json['experience'],
      workType: json['work_type'],
      salary: json['salary'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'job_id': jobId,
      'company_logo': companyLogo,
      'company_name': companyName,
      'company_full_name': companyFullName,
      'location': location,
      'job_title': jobTitle,
      'applicant_count': applicantCount,
      'duration': duration,
      'status': status,
      'applied_date': appliedDate,
      'applied_at': appliedAt?.toIso8601String(),
      'description': description,
      'experience': experience,
      'work_type': workType,
      'salary': salary,
    };
  }

  // Helper method untuk status color
  Color getStatusColor() {
    switch (status.toLowerCase()) {
      case 'approved':
        return const Color(0xFF10B981); // Green - Accepted
      case 'under review':
      case 'applied':
        return const Color(0xFFF59E0B); // Orange - Applied
      case 'interview':
        return const Color(0xFF3B82F6); // Blue - Applied
      case 'rejected':
        return const Color(0xFFEF4444); // Red - Rejected
      default:
        return const Color(0xFF6B7280); // Gray
    }
  }

  // Copy with method
  AppliedJobModel copyWith({
    String? id,
    String? jobId,
    String? companyLogo,
    String? companyName,
    String? companyFullName,
    String? location,
    String? jobTitle,
    String? applicantCount,
    String? duration,
    String? status,
    String? appliedDate,
    DateTime? appliedAt,
    String? description,
    String? experience,
    String? workType,
    String? salary,
  }) {
    return AppliedJobModel(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      companyLogo: companyLogo ?? this.companyLogo,
      companyName: companyName ?? this.companyName,
      companyFullName: companyFullName ?? this.companyFullName,
      location: location ?? this.location,
      jobTitle: jobTitle ?? this.jobTitle,
      applicantCount: applicantCount ?? this.applicantCount,
      duration: duration ?? this.duration,
      status: status ?? this.status,
      appliedDate: appliedDate ?? this.appliedDate,
      appliedAt: appliedAt ?? this.appliedAt,
      description: description ?? this.description,
      experience: experience ?? this.experience,
      workType: workType ?? this.workType,
      salary: salary ?? this.salary,
    );
  }
}