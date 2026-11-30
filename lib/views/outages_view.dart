import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class OutagesView extends StatelessWidget {
  const OutagesView({super.key});

  static const days = [
    ('Peer', 1, '1h 05m'),
    ('Mangal', 0, '-'),
    ('Budh', 2, '2h 10m'),
    ('Jumeraat', 0, '-'),
    ('Juma', 1, '45m'),
    ('Hafta', 0, '-'),
    ('Itwaar', 0, '-'),
  ];

  @override
  Widget build(BuildContext context) {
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
              const Text('Outages is hafte',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Pichle 7 din mein light kitni baar gayi',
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
                    Text('4',
                        style: TextStyle(fontSize: 48, fontWeight: FontWeight.w800)),
                    Text('Kul outages', style: TextStyle(color: AppColors.muted)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    for (final d in days)
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(d.$1,
                                  style: const TextStyle(fontWeight: FontWeight.w700)),
                            ),
                            Text(
                              d.$2 == 0 ? 'Koi outage nahi' : '${d.$2} outage · ${d.$3}',
                              style: TextStyle(
                                color: d.$2 == 0 ? AppColors.accent : AppColors.coral,
                                fontSize: 12,
                              ),
                            ),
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