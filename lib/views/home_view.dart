import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../viewmodels/app_controller.dart';
import '../widgets/common_widgets.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _pulse; // glow (aage peeche)
  late final AnimationController _wave; // phailti lehren
  final ValueNotifier<int> _secs = ValueNotifier<int>(0);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))
      ..forward();
    _pulse = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _wave = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))
      ..repeat();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _secs.value++);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _intro.dispose();
    _pulse.dispose();
    _wave.dispose();
    _secs.dispose();
    super.dispose();
  }

  Animation<double> _step(double from, double to) => CurvedAnimation(
        parent: _intro,
        curve: Interval(from.clamp(0.0, 1.0), to.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
      );

  Widget _reveal(Animation<double> a, Widget child) {
    return FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.14), end: Offset.zero).animate(a),
        child: child,
      ),
    );
  }

  String _fmtTime(int totalSeconds) {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}m ${s.toString().padLeft(2, '0')}s';
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  // ---------- Header ----------
  Widget _header(AppController c) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Assalam o Alaikum',
                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
              const SizedBox(height: 6),
              _Press(
                onTap: () => Get.toNamed(AppRoutes.area),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.chipBorder),
                  ),
                  child: Obx(() => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.location_on, size: 16, color: AppColors.accent),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text('${c.area.value}, ${c.city.value}',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w700)),
                          ),
                          const Icon(Icons.keyboard_arrow_down, size: 18),
                        ],
                      )),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        _Press(
          onTap: () => Get.toNamed(AppRoutes.notifications),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.chipBorder),
                ),
                child: const Icon(Icons.notifications_none, size: 22),
              ),
              Positioned(
                right: 2,
                top: 2,
                child: AnimatedBuilder(
                  animation: _pulse,
                  builder: (_, __) => Container(
                    width: 10 + 2 * _pulse.value,
                    height: 10 + 2 * _pulse.value,
                    decoration: BoxDecoration(
                      color: AppColors.coral,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.background, width: 2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------- Hero ----------
  Widget _hero(AppController c) {
    return Obx(() {
      final on = c.powerOn.value;
      final mins = c.outageMinutes.value;
      final color = on ? AppColors.accent : AppColors.coral;
      final progress = on ? 1.0 : (mins / (mins + 70)).clamp(0.05, 0.95);

      return AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: on
                ? const [Color(0xFF17614F), Color(0xFF123A3F)]
                : const [Color(0xFF45313A), Color(0xFF123A3F)],
          ),
          border: Border.all(color: color.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.18), blurRadius: 30, offset: const Offset(0, 12)),
          ],
        ),
        child: Column(
          children: [
            // chhota status chip
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, __) => Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: color.withOpacity(0.6),
                              blurRadius: 4 + 6 * _pulse.value),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('ABHI KI HALAT',
                      style: TextStyle(
                          color: color, fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // bulb + ring + lehren
            SizedBox(
              width: 170,
              height: 170,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _wave,
                    builder: (_, __) {
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          for (int i = 0; i < 2; i++)
                            Builder(builder: (_) {
                              final t = (_wave.value + i * 0.5) % 1.0;
                              final s = 96 + 70 * t;
                              return Container(
                                width: s,
                                height: s,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: color.withOpacity((1 - t) * 0.35), width: 2),
                                ),
                              );
                            }),
                        ],
                      );
                    },
                  ),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: progress),
                    duration: const Duration(milliseconds: 1400),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, __) => CustomPaint(
                      size: const Size(128, 128),
                      painter: _ArcPainter(progress: v, color: color),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, child) => Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.background,
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.25 + 0.25 * _pulse.value),
                            blurRadius: 22 + 14 * _pulse.value,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: child,
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 450),
                      transitionBuilder: (w, a) => ScaleTransition(
                          scale: a, child: FadeTransition(opacity: a, child: w)),
                      child: Icon(
                        on ? Icons.lightbulb : Icons.lightbulb_outline,
                        key: ValueKey(on),
                        size: 42,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                on ? 'Light aa gayi hai' : 'Light nahi hai',
                key: ValueKey('t$on'),
                style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 6),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                on
                    ? 'Aapke area mein bijli bahal hai'
                    : '126 logon ne report kiya hai',
                key: ValueKey('s$on'),
                style: const TextStyle(color: AppColors.muted, fontSize: 13),
              ),
            ),
            const SizedBox(height: 16),

            // niche live timer / bahal strip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: on
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.check_circle, size: 18, color: AppColors.accent),
                        SizedBox(width: 8),
                        Text('Bijli bahal hai, enjoy karein',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Band hue',
                                  style: TextStyle(color: AppColors.muted, fontSize: 11)),
                              const SizedBox(height: 2),
                              ValueListenableBuilder<int>(
                                valueListenable: _secs,
                                builder: (_, s, __) => Text(
                                  _fmtTime(mins * 60 + s),
                                  style: const TextStyle(
                                      fontSize: 17, fontWeight: FontWeight.w800),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(width: 1, height: 30, color: AppColors.chipBorder),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              Text('Andaza',
                                  style: TextStyle(color: AppColors.muted, fontSize: 11)),
                              SizedBox(height: 2),
                              Text('~1h 10m baqi',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent)),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      );
    });
  }

  // ---------- Action button ----------
  Widget _action(AppController c) {
    return Obx(() {
      final on = c.powerOn.value;
      final colors = on
          ? const [Color(0xFFFFA98F), AppColors.coral, Color(0xFFE5674A)]
          : const [Color(0xFF7CF0BE), AppColors.accent, Color(0xFF28B97A)];
      final shadow = on ? AppColors.coral : AppColors.accent;
      return _Press(
        onTap: () => c.quickReport(!on),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: colors),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: shadow.withOpacity(0.4), blurRadius: 22, offset: const Offset(0, 8)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(on ? Icons.flash_off : Icons.flash_on,
                    key: ValueKey(on), color: AppColors.onAccent),
              ),
              const SizedBox(width: 10),
              Text(
                on ? 'Light chali gayi' : 'Light aa gayi',
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.onAccent),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ---------- Stats ----------
  Widget _stat({
    required IconData icon,
    required String label,
    required Widget value,
    required String route,
    bool last = false,
  }) {
    return Expanded(
      child: _Press(
        onTap: () => Get.toNamed(route),
        child: Container(
          margin: EdgeInsets.only(right: last ? 0 : 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.chipBorder.withOpacity(0.6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(icon, size: 15, color: AppColors.accent),
                  ),
                  const Spacer(),
                  const Icon(Icons.arrow_outward, size: 14, color: AppColors.muted),
                ],
              ),
              const SizedBox(height: 12),
              value,
              const SizedBox(height: 2),
              Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _countInt(int end) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: end),
      duration: const Duration(milliseconds: 1300),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) =>
          Text('$v', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    );
  }

  Widget _countDuration(int endMinutes) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: endMinutes),
      duration: const Duration(milliseconds: 1300),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => Text('${v ~/ 60}h ${v % 60}m',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
    );
  }

  // ---------- Hafta waar chart ----------
  Widget _weekChart() {
    const labels = ['P', 'M', 'B', 'J', 'J', 'H', 'I'];
    const mins = [65, 0, 130, 0, 45, 0, 0];
    const todayIndex = 6;
    return _Press(
      onTap: () => Get.toNamed(AppRoutes.outages),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.chipBorder.withOpacity(0.6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('Is hafte ki halat',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                ),
                Row(
                  children: const [
                    CircleAvatar(radius: 4, backgroundColor: AppColors.coral),
                    SizedBox(width: 4),
                    Text('Band', style: TextStyle(color: AppColors.muted, fontSize: 11)),
                    SizedBox(width: 10),
                    CircleAvatar(radius: 4, backgroundColor: AppColors.accent),
                    SizedBox(width: 4),
                    Text('Light thi', style: TextStyle(color: AppColors.muted, fontSize: 11)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 100,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (int i = 0; i < 7; i++)
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                                begin: 0, end: mins[i] == 0 ? 8 : (mins[i] / 130 * 70).clamp(14, 70)),
                            duration: Duration(milliseconds: 700 + i * 120),
                            curve: Curves.easeOutBack,
                            builder: (_, h, __) => Container(
                              width: 18,
                              height: math.max(h, 0),
                              decoration: BoxDecoration(
                                color: mins[i] == 0
                                    ? AppColors.accent.withOpacity(0.45)
                                    : AppColors.coral,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(labels[i],
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    i == todayIndex ? FontWeight.w800 : FontWeight.w500,
                                color: i == todayIndex ? AppColors.accent : AppColors.muted,
                              )),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(current: 0),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F3A3F), AppColors.background],
            stops: [0.0, 0.35],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  _reveal(_step(0.0, 0.35), _header(c)),
                  const SizedBox(height: 16),
                  _reveal(_step(0.1, 0.55), _hero(c)),
                  const SizedBox(height: 14),
                  _reveal(_step(0.25, 0.65), _action(c)),
                  const SizedBox(height: 14),
                  _reveal(
                    _step(0.35, 0.75),
                    Row(
                      children: [
                        _stat(
                          icon: Icons.flash_off,
                          label: 'Outages is hafte',
                          value: _countInt(4),
                          route: AppRoutes.outages,
                        ),
                        _stat(
                          icon: Icons.timer_outlined,
                          label: 'Average band',
                          value: _countDuration(80),
                          route: AppRoutes.average,
                        ),
                        _stat(
                          icon: Icons.groups_outlined,
                          label: 'Reporters',
                          value: _countInt(128),
                          route: AppRoutes.reporters,
                          last: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _reveal(_step(0.45, 0.85), _weekChart()),
                  const SizedBox(height: 20),
                  _reveal(
                    _step(0.55, 0.9),
                    Row(
                      children: [
                        const Expanded(
                          child: Text('Taaza reports',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        ),
                        GestureDetector(
                          onTap: () => Get.offAllNamed(AppRoutes.reports),
                          child: Row(
                            children: const [
                              Text('Sab dekhein',
                                  style: TextStyle(color: AppColors.accent, fontSize: 12)),
                              SizedBox(width: 2),
                              Icon(Icons.chevron_right, size: 16, color: AppColors.accent),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Obx(() {
                    final items = c.reports.take(3).toList();
                    return Column(
                      children: [
                        for (int i = 0; i < items.length; i++)
                          _reveal(_step(0.6 + i * 0.1, 0.9 + i * 0.1), ReportTile(r: items[i])),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// dabane par chhota hone wala wrapper
class _Press extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _Press({required this.child, required this.onTap});

  @override
  State<_Press> createState() => _PressState();
}

class _PressState extends State<_Press> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) {
        setState(() => _down = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _down ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: widget.child,
      ),
    );
  }
}

// gol progress ring
class _ArcPainter extends CustomPainter {
  final double progress;
  final Color color;
  _ArcPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..color = AppColors.track;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round
      ..color = color;
    final r = rect.deflate(4);
    canvas.drawArc(r, 0, 2 * math.pi, false, track);
    canvas.drawArc(r, -math.pi / 2, 2 * math.pi * progress, false, arc);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) =>
      old.progress != progress || old.color != color;
}