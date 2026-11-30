import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/app_data.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../viewmodels/app_controller.dart';
import '../widgets/common_widgets.dart';

class AreaView extends StatelessWidget {
  const AreaView({super.key});

  void _goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => _goBack(context),
                icon: const Icon(Icons.chevron_left),
                style: IconButton.styleFrom(backgroundColor: AppColors.surface),
              ),
              const SizedBox(height: 8),
              const Text('Apna area chunein',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text(
                'Sooba, shehar aur phir apna mohalla. Taake sahi area ki light ka status nazar aaye.',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (v) => c.search.value = v.trim().toLowerCase(),
                      decoration: InputDecoration(
                        hintText: 'Shehar ya area dhoondein',
                        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
                        prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.muted),
                        filled: true,
                        fillColor: AppColors.surface,
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.accent),
                    ),
                    child: const Icon(Icons.my_location, size: 20, color: AppColors.accent),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Obx(() => SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final p in kLocations.keys)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChipPill(
                              label: p,
                              selected: c.province.value == p,
                              onTap: () => c.province.value = p,
                            ),
                          ),
                      ],
                    ),
                  )),
              const SizedBox(height: 12),
              Expanded(
                child: Obx(() {
                  final q = c.search.value;
                  final cities = kLocations[c.province.value]!.entries.where((e) {
                    if (q.isEmpty) return true;
                    return e.key.toLowerCase().contains(q) ||
                        e.value.any((a) => a.toLowerCase().contains(q));
                  }).toList();
                  return ListView(
                    children: [
                      for (final e in cities) _cityCard(c, e.key, e.value),
                    ],
                  );
                }),
              ),
              PrimaryButton(
                label: 'Aage barhein',
                onTap: () => Get.offAllNamed(AppRoutes.home),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cityCard(AppController c, String name, List<String> areas) {
    final selected = c.city.value == name;
    return GestureDetector(
      onTap: () => c.selectCity(name),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? AppColors.accent : AppColors.surface),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text('${areas.length} areas',
                          style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                    ],
                  ),
                ),
                selected
                    ? const CircleAvatar(
                        radius: 11,
                        backgroundColor: AppColors.accent,
                        child: Icon(Icons.check, size: 14, color: AppColors.onAccent),
                      )
                    : Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.chipBorder),
                        ),
                      ),
              ],
            ),
            if (selected) ...[
              const SizedBox(height: 10),
              const Text('APNA AREA',
                  style: TextStyle(color: AppColors.accent, fontSize: 10, letterSpacing: 1.2)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final a in areas)
                    ChipPill(
                      label: a,
                      selected: c.area.value == a,
                      onTap: () => c.area.value = a,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}