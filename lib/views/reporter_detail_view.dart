import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/reporter_data.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class ReporterDetailView extends StatefulWidget {
  const ReporterDetailView({super.key});

  @override
  State<ReporterDetailView> createState() => _ReporterDetailViewState();
}

class _ReporterDetailViewState extends State<ReporterDetailView>
    with SingleTickerProviderStateMixin {
  late final Reporter r;
  late final AnimationController _intro;
  bool following = false;

  @override
  void initState() {
    super.initState();
    final arg = Get.arguments;
    // page refresh par arguments nahi milte, isliye pehla reporter dikha dete hain
    r = arg is Reporter ? arg : kReporters.first;
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))
      ..forward();
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  Animation<double> _step(double a, double b) => CurvedAnimation(
      parent: _intro, curve: Interval(a, b, curve: Curves.easeOutCubic));

  Widget _reveal(Animation<double> a, Widget child) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position:
              Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(a),
          child: child,
        ),
      );

  void _goBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.back();
    } else {
      Get.offAllNamed(AppRoutes.reporters);
    }
  }

  Widget _statBox(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.chipBorder.withOpacity(0.5)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: AppColors.accent),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.muted),
          const SizedBox(width: 12),
          Expanded(
              child: Text(label,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => _goBack(context),
                    icon: const Icon(Icons.chevron_left),
                    style: IconButton.styleFrom(backgroundColor: AppColors.surface),
                  ),
                ),
                const SizedBox(height: 4),

                // profile header
                _reveal(
                  _step(0.0, 0.5),
                  Column(
                    children: [
                      SizedBox(
                        width: 130,
                        height: 130,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: r.accuracy / 100),
                              duration: const Duration(milliseconds: 1400),
                              curve: Curves.easeOutCubic,
                              builder: (_, v, __) => CustomPaint(
                                size: const Size(130, 130),
                                painter: _RingPainter(progress: v),
                              ),
                            ),
                            Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.track,
                                boxShadow: [
                                  BoxShadow(
                                      color: AppColors.accent.withOpacity(0.25),
                                      blurRadius: 26),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(r.name[0],
                                  style: const TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.accent)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(r.name,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text('${r.block} · ${r.area}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.verified, size: 16, color: AppColors.accent),
                            const SizedBox(width: 6),
                            Text(r.badge,
                                style: const TextStyle(
                                    color: AppColors.accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(r.bio,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.muted, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // stats
                _reveal(
                  _step(0.2, 0.65),
                  Row(
                    children: [
                      _statBox('${r.reports}', 'Reports', Icons.flag_outlined),
                      _statBox('${r.confirms}', 'Confirms', Icons.thumb_up_alt_outlined),
                      _statBox('${r.accuracy}%', 'Durust', Icons.track_changes),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // follow button
                _reveal(
                  _step(0.3, 0.75),
                  GestureDetector(
                    onTap: () => setState(() => following = !following),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: following
                            ? null
                            : const LinearGradient(
                                colors: [Color(0xFF7CF0BE), AppColors.accent]),
                        color: following ? AppColors.surface : null,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: following ? AppColors.accent : Colors.transparent),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(following ? Icons.check : Icons.person_add_alt_1,
                              size: 20,
                              color: following ? AppColors.accent : AppColors.onAccent),
                          const SizedBox(width: 8),
                          Text(following ? 'Follow kar rahe hain' : 'Follow karein',
                              style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  color: following ? AppColors.accent : AppColors.onAccent)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // maloomat
                _reveal(
                  _step(0.4, 0.85),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.chipBorder.withOpacity(0.5)),
                    ),
                    child: Column(
                      children: [
                        _infoRow(Icons.calendar_month_outlined, 'Member since', r.since),
                        Divider(height: 1, color: AppColors.chipBorder.withOpacity(0.5)),
                        _infoRow(Icons.location_on_outlined, 'Block', r.block),
                        Divider(height: 1, color: AppColors.chipBorder.withOpacity(0.5)),
                        _infoRow(Icons.military_tech_outlined, 'Darja', r.badge),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                _reveal(
                  _step(0.5, 0.9),
                  const Text('Taaza reports',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                ),
                const SizedBox(height: 10),
                for (int i = 0; i < r.recent.length; i++)
                  _reveal(
                    _step(math.min(0.55 + i * 0.1, 0.8), math.min(0.9 + i * 0.1, 1.0)),
                    _activityTile(r.recent[i]),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _activityTile(RecentActivity a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor:
                a.isOn ? AppColors.accent : AppColors.coral.withOpacity(0.15),
            child: Icon(a.isOn ? Icons.lightbulb : Icons.lightbulb_outline,
                size: 18, color: a.isOn ? AppColors.onAccent : AppColors.coral),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.isOn ? 'Light aa gayi' : 'Light chali gayi',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 2),
                Text('${a.block} · ${a.time}',
                    style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.track,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text('+${a.confirms}',
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(5);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..color = AppColors.track;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..color = AppColors.accent;
    canvas.drawArc(rect, 0, 2 * math.pi, false, track);
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, arc);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.progress != progress;
}