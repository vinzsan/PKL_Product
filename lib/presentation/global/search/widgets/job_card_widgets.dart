import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/search/controllers/search_controller.dart'; 

class JobCard extends StatelessWidget {
  // JobItem sekarang dikenali karena import di atas
  final JobItem job;

  const JobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul + Badge 'New'
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              Flexible(
                child: Text(
                  job.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black, // Judul sudah hitam pekat, ini bagus
                    height: 1.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              const SizedBox(width: 8),
              
              if (job.isNew)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEB3B), 
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'New',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Company
          Row(
            children: [
              // ✅ PERBAIKAN: Warna Ikon Perusahaan (lebih gelap)
              const Icon(
                Icons.business_outlined,
                size: 18,
                color: Colors.black87, // Ganti dari Color(0xFF444444)
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  job.company,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    // ✅ PERBAIKAN: Warna Teks Perusahaan (hitam pekat)
                    color: Colors.black, // Ganti dari Color(0xFF222222)
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 6),
          
          // Location
          Row(
            children: [
              // ✅ PERBAIKAN: Warna Ikon Lokasi (lebih gelap)
              const Icon(
                Icons.location_on_outlined,
                size: 18,
                color: Colors.black87, // Ganti dari Color(0xFF444444)
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  job.location,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    // ✅ PERBAIKAN: Warna Teks Lokasi (hitam pekat)
                    color: Colors.black, // Ganti dari Color(0xFF222222)
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}