import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class AverageView extends StatelessWidget {
  const AverageView({super.key});

  static const bars = [
    ('Peer', 65),
    ('Mangal', 0),
    ('Budh', 130),
    ('Jumeraat', 0),
    ('Juma', 45),
    ('Hafta', 0),
    ('Itwaar', 0),
  ];

  @override
  Widget build(BuildContext context) {
    const maxMin = 130.0;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Get.back();
                  } else {
                    Get.offAllNamed(AppRoutes.home);
                  }
                },
                icon: const Icon(Icons.chevron_left),
                style: IconButton.styleFrom(backgroundColor: AppColors.surface),
              ),
              const SizedBox(height: 8),
              const Text('Average band',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Ek outage mein light average kitni der band rehti hai',
                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  children: [
                    Text('1h 20m',
                        style: TextStyle(fontSize: 44, fontWeight: FontWeight.w800)),
                    Text('Average band', style: TextStyle(color: AppColors.muted)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text('Din ke hisab se (minute)',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: [
                    for (final b in bars)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 70,
                              child: Text(b.$1,
                                  style: const TextStyle(
                                      color: AppColors.muted, fontSize: 12)),
                            ),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: b.$2 / maxMin,
                                  minHeight: 10,
                                  backgroundColor: AppColors.track,
                                  color: AppColors.accent,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text('${b.$2}m', style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}