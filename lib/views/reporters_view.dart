import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/reporter_data.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class ReportersView extends StatefulWidget {
  const ReportersView({super.key});

  @override
  State<ReportersView> createState() => _ReportersViewState();
}

class _ReportersViewState extends State<ReportersView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro;
  String _q = '';

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))
      ..forward();
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Animation<double> _item(int i) {
    final start = math.min(0.08 * i, 0.6);
    final end = math.min(start + 0.4, 1.0);
    return CurvedAnimation(
        parent: _intro, curve: Interval(start, end, curve: Curves.easeOutCubic));
  }

  Color _rankColor(int i) {
    switch (i) {
      case 0:
        return const Color(0xFFF3C63A);
      case 1:
        return const Color(0xFFC9D3D6);
      case 2:
        return const Color(0xFFCD8B5A);
      default:
        return AppColors.track;
    }
  }

  void _goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = kReporters
        .where((r) =>
            _q.isEmpty ||
            r.name.toLowerCase().contains(_q) ||
            r.block.toLowerCase().contains(_q))
        .toList();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () => _goBack(context),
                    icon: const Icon(Icons.chevron_left),
                    style: IconButton.styleFrom(backgroundColor: AppColors.surface),
                  ),
                  const SizedBox(height: 8),
                  const Text('Reporters',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  const Text('Aapke area ke log jo light ki report karte hain',
                      style: TextStyle(color: AppColors.muted, fontSize: 12)),
                  const SizedBox(height: 16),

                  // total card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF17614F), AppColors.surface],
                      ),
                      border: Border.all(color: AppColors.accent.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TweenAnimationBuilder<int>(
                                tween: IntTween(begin: 0, end: 128),
                                duration: const Duration(milliseconds: 1300),
                                curve: Curves.easeOutCubic,
                                builder: (_, v, __) => Text('$v',
                                    style: const TextStyle(
                                        fontSize: 44, fontWeight: FontWeight.w800)),
                              ),
                              const Text('Kul reporters',
                                  style: TextStyle(color: AppColors.muted)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.groups_rounded,
                              size: 32, color: AppColors.accent),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // search
                  TextField(
                    onChanged: (v) => setState(() => _q = v.trim().toLowerCase()),
                    decoration: InputDecoration(
                      hintText: 'Naam ya block se dhoondein',
                      hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
                      prefixIcon:
                          const Icon(Icons.search, size: 20, color: AppColors.muted),
                      filled: true,
                      fillColor: AppColors.surface,
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text('Sab se zyada reports',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 10),

                  Expanded(
                    child: list.isEmpty
                        ? const Center(
                            child: Text('Koi reporter nahi mila',
                                style: TextStyle(color: AppColors.muted)))
                        : ListView.builder(
                            padding: const EdgeInsets.only(bottom: 20),
                            itemCount: list.length,
                            itemBuilder: (_, i) {
                              final r = list[i];
                              final a = _item(i);
                              final top3 = i < 3 && _q.isEmpty;
                              return FadeTransition(
                                opacity: a,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                          begin: const Offset(0.15, 0), end: Offset.zero)
                                      .animate(a),
                                  child: _tile(r, i, top3),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(Reporter r, int i, bool top3) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.reporterDetail, arguments: r),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: top3
                ? _rankColor(i).withOpacity(0.5)
                : AppColors.chipBorder.withOpacity(0.5),
          ),
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.track,
                  child: Text(r.name[0],
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          color: AppColors.accent)),
                ),
                if (top3)
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: _rankColor(i),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surface, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: Text('${i + 1}',
                          style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1B2A2C))),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.name,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text('${r.block} · ${r.badge}',
                      style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: r.accuracy / 100),
                      duration: const Duration(milliseconds: 1000),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => LinearProgressIndicator(
                        value: v,
                        minHeight: 4,
                        backgroundColor: AppColors.track,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${r.reports}',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.accent)),
                const Text('reports',
                    style: TextStyle(color: AppColors.muted, fontSize: 11)),
              ],
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}