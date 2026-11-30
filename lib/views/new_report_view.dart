import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../viewmodels/app_controller.dart';
import '../widgets/common_widgets.dart';

class NewReportView extends StatelessWidget {
  const NewReportView({super.key});

  void _goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.reports);
    }
  }

  Widget _option(AppController c, bool isOn, String title, String sub) {
    return Expanded(
      child: Obx(() {
        final selected = c.reportIsOn.value == isOn;
        return GestureDetector(
          onTap: () => c.reportIsOn.value = isOn,
          child: Container(
            margin: EdgeInsets.only(right: isOn ? 0 : 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected ? AppColors.accent : AppColors.surface,
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: isOn ? AppColors.accent : AppColors.track,
                  child: Icon(
                    isOn ? Icons.lightbulb : Icons.lightbulb_outline,
                    size: 18,
                    color: isOn ? AppColors.onAccent : AppColors.muted,
                  ),
                ),
                const SizedBox(height: 18),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 2),
                Text(sub, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
              ],
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
              const Text('Kya hua?',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text(
                'Apne area ki light ka haal batayein. Baqi mohalle walon ke kaam aayega.',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _option(c, false, 'Light chali gayi', 'Bijli band hai'),
                  _option(c, true, 'Light aa gayi', 'Bijli wapas aa gayi'),
                ],
              ),
              const SizedBox(height: 20),
              const Text('KAB HUA?',
                  style: TextStyle(color: AppColors.muted, fontSize: 11, letterSpacing: 1.1)),
              const SizedBox(height: 8),
              Obx(() => Row(
                    children: [
                      for (int i = 0; i < AppController.whenLabels.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChipPill(
                            label: AppController.whenLabels[i],
                            selected: c.whenIndex.value == i,
                            onTap: () => c.whenIndex.value = i,
                          ),
                        ),
                    ],
                  )),
              const SizedBox(height: 20),
              const Text('NOTE (OPTIONAL)',
                  style: TextStyle(color: AppColors.muted, fontSize: 11, letterSpacing: 1.1)),
              const SizedBox(height: 8),
              TextField(
                controller: c.noteCtrl,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Jaise: transformer ki awaaz aayi thi',
                  hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: AppColors.accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Obx(() => Text('${c.area.value}, ${c.city.value}',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                    ),
                    GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.area),
                      child: const Text('Badlein',
                          style: TextStyle(color: AppColors.accent, fontSize: 12)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(label: 'Report bhejein', onTap: c.submitReport),
            ],
          ),
        ),
      ),
    );
  }
}