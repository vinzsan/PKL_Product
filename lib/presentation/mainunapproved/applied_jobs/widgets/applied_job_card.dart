import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/applied_jobs/applied_job_model.dart';

class AppliedJobCard extends StatelessWidget {
  final AppliedJobModel job;
  final VoidCallback onTap;

  const AppliedJobCard({
    super.key,
    required this.job,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 12),
            _buildDescription(),
            const SizedBox(height: 12),
            _buildJobDetails(),
          ],
        ),
      ),
    );
  }

  // Header: Company Logo + Job Title + Status Badge
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCompanyLogo(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                job.jobTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                job.companyName,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildCompanyLogo() {
    return Container(
      width: 48,
      height: 48,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(
        job.companyLogo,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.business,
            size: 24,
            color: Color(0xFF9CA3AF),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge() {
    final statusColor = job.getStatusColor();
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        _getStatusLabel(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: statusColor,
        ),
      ),
    );
  }

  String _getStatusLabel() {
    switch (job.status.toLowerCase()) {
      case 'approved':
        return 'Accepted';
      case 'under review':
      case 'applied':
        return 'Applied';
      case 'interview':
        return 'Applied';
      case 'rejected':
        return 'Rejected';
      default:
        return job.status;
    }
  }

  // Description Section
  Widget _buildDescription() {
    return Text(
      'We can be mighty. Explore a curated list of companies with less than 150 employees, updated every week.',
      style: TextStyle(
        fontSize: 13,
        color: Colors.grey[700],
        height: 1.5,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  // Job Details: Experience, Remote, Salary
  Widget _buildJobDetails() {
    return Row(
      children: [
        _buildDetailChip('4-5 years exp.'),
        const SizedBox(width: 8),
        _buildDetailChip('Remote'),
        const SizedBox(width: 8),
        _buildDetailChip('\$10k/month'),
      ],
    );
  }

  Widget _buildDetailChip(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: Color(0xFF6B7280),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}