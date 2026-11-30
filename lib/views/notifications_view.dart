import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const items = [
    (true, 'Light aa gayi', 'Gulshan-e-Iqbal mein bijli bahal ho gayi hai', '5 min pehle', true),
    (false, 'Light chali gayi', 'Block 13-D mein 12 logon ne outage report kiya', '42 min pehle', true),
    (false, 'Light chali gayi', 'Block 7 mein bijli band hai', '1 ghanta pehle', false),
    (true, 'Light aa gayi', 'Block 3 mein bijli wapas aa gayi', '3 ghante pehle', false),
    (false, 'Outage ka andaza', 'Aaj shaam 6 baje ke qareeb light jaane ka imkaan hai', 'Kal', false),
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
              const Text('Notifications',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Aapke area ki light ke alerts',
                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, i) {
                    final n = items[i];
                    final isOn = n.$1;
                    final unread = n.$5;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: unread ? AppColors.accent.withOpacity(0.5) : AppColors.surface,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: isOn
                                ? AppColors.accent
                                : AppColors.coral.withOpacity(0.15),
                            child: Icon(
                              isOn ? Icons.lightbulb : Icons.lightbulb_outline,
                              size: 18,
                              color: isOn ? AppColors.onAccent : AppColors.coral,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(n.$2,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700, fontSize: 14)),
                                    ),
                                    if (unread)
                                      const CircleAvatar(
                                          radius: 4, backgroundColor: AppColors.accent),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(n.$3,
                                    style: const TextStyle(
                                        color: AppColors.muted, fontSize: 12)),
                                const SizedBox(height: 6),
                                Text(n.$4,
                                    style: const TextStyle(
                                        color: AppColors.muted, fontSize: 11)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}