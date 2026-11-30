import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../viewmodels/app_controller.dart';
import '../widgets/common_widgets.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    const filters = ['Sab', 'Light gayi', 'Light aa gayi'];
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(current: 1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.offAllNamed(AppRoutes.home),
                    icon: const Icon(Icons.chevron_left),
                    style: IconButton.styleFrom(backgroundColor: AppColors.surface),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () => Get.toNamed(AppRoutes.report),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Report'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: AppColors.onAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text('Taaza reports',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              Obx(() => Text('${c.area.value} · aakhri 24 ghante',
                  style: const TextStyle(color: AppColors.muted, fontSize: 12))),
              const SizedBox(height: 14),
              Obx(() => Row(
                    children: [
                      for (int i = 0; i < filters.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChipPill(
                            label: filters[i],
                            selected: c.filter.value == i,
                            onTap: () => c.filter.value = i,
                          ),
                        ),
                    ],
                  )),
              const SizedBox(height: 14),
              Expanded(
                child: Obx(() {
                  final list = c.filtered;
                  if (list.isEmpty) {
                    return const Center(
                      child: Text('Koi report nahi mili',
                          style: TextStyle(color: AppColors.muted)),
                    );
                  }
                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) => ReportTile(r: list[i]),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}