import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _pulse;
  late final AnimationController _spin;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..forward();
    _pulse = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _spin = AnimationController(vsync: this, duration: const Duration(seconds: 24))
      ..repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _pulse.dispose();
    _spin.dispose();
    super.dispose();
  }

  // intro ke hisse ko alag alag waqt par dikhane ke liye
  Animation<double> _step(double from, double to) => CurvedAnimation(
        parent: _intro,
        curve: Interval(from, to, curve: Curves.easeOutCubic),
      );

  Widget _reveal(Animation<double> a, Widget child) {
    return FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero).animate(a),
        child: child,
      ),
    );
  }

  Widget _feature(IconData icon, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 2),
                Text(sub,
                    style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final logoSize = math.min(size.width * 0.58, size.height * 0.30).clamp(150.0, 260.0);
    final ringSize = logoSize + 44;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.45),
            radius: 1.2,
            colors: [Color(0xFF1B5A60), AppColors.background, Color(0xFF041417)],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // piche halka bara watermark
            Positioned(
              left: -size.width * 0.3,
              bottom: -size.width * 0.1,
              child: Opacity(
                opacity: 0.04,
                child: SvgPicture.asset('assets/logo.svg', width: size.width * 1.2),
              ),
            ),

            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),

                        // upar chhota badge
                        _reveal(
                          _step(0.0, 0.4),
                          Container(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: AppColors.surface.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.chipBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.bolt, size: 16, color: AppColors.accent),
                                SizedBox(width: 6),
                                Text('Live light tracker',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.text)),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // logo + ghoomti ring + glow
                        FadeTransition(
                          opacity: _step(0.0, 0.5),
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.7, end: 1.0).animate(
                                CurvedAnimation(
                                    parent: _intro, curve: Curves.easeOutBack)),
                            child: SizedBox(
                              width: ringSize,
                              height: ringSize,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  AnimatedBuilder(
                                    animation: _pulse,
                                    builder: (_, __) => Container(
                                      width: logoSize,
                                      height: logoSize,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.accent
                                                .withOpacity(0.22 + 0.2 * _pulse.value),
                                            blurRadius: 50 + 30 * _pulse.value,
                                            spreadRadius: 4,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  RotationTransition(
                                    turns: _spin,
                                    child: CustomPaint(
                                      size: Size(ringSize, ringSize),
                                      painter: _DotRingPainter(),
                                    ),
                                  ),
                                  SvgPicture.asset('assets/logo.svg',
                                      width: logoSize, height: logoSize),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // naam + tagline
                        _reveal(
                          _step(0.4, 0.8),
                          Column(
                            children: [
                              const Text(
                                'ROSHAN PAKISTAN',
                                style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 3.5,
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                      width: 28, height: 2, color: AppColors.accent),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                    child: Icon(Icons.nightlight_round,
                                        size: 14, color: AppColors.accent),
                                  ),
                                  Container(
                                      width: 28, height: 2, color: AppColors.accent),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Aapke mohalle ki light,\naapke haath mein',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 15,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // features ka glass card
                        _reveal(
                          _step(0.55, 0.95),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.surface.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: AppColors.chipBorder.withOpacity(0.7)),
                            ),
                            child: Column(
                              children: [
                                _feature(Icons.flash_on, 'Live status',
                                    'Apne area ki light ka haal abhi dekhein'),
                                Divider(
                                    height: 1,
                                    color: AppColors.chipBorder.withOpacity(0.5)),
                                _feature(Icons.groups_outlined, 'Mohalle ki reports',
                                    'Padosiyon ki reports ek jagah'),
                                Divider(
                                    height: 1,
                                    color: AppColors.chipBorder.withOpacity(0.5)),
                                _feature(Icons.notifications_none, 'Foran alerts',
                                    'Light aane jaane par pata chal jaye'),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 26),

                        // asli button
                        _reveal(
                          _step(0.7, 1.0),
                          _StartButton(
                            onTap: () => Get.offAllNamed(AppRoutes.home),
                          ),
                        ),

                        const SizedBox(height: 14),
                        _reveal(
                          _step(0.8, 1.0),
                          const Text(
                            'Muft · Sirf 1 minute mein shuru',
                            style: TextStyle(color: AppColors.muted, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Button: gradient, glow, dabne par chhota hota hai
class _StartButton extends StatefulWidget {
  final VoidCallback onTap;
  const _StartButton({required this.onTap});

  @override
  State<_StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<_StartButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) {
        setState(() => _down = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _down ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          height: 60,
          padding: const EdgeInsets.only(left: 24, right: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7CF0BE), AppColors.accent, Color(0xFF28B97A)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.45),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Shuru karein',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.onAccent,
                  ),
                ),
              ),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.onAccent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.arrow_forward_rounded,
                    color: AppColors.accent, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// logo ke gird dotted ring
class _DotRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 4;
    const count = 48;
    for (int i = 0; i < count; i++) {
      final angle = 2 * math.pi * i / count;
      final p = center + Offset(math.cos(angle), math.sin(angle)) * radius;
      final strong = i % 4 == 0;
      final paint = Paint()
        ..color = AppColors.accent.withOpacity(strong ? 0.9 : 0.35);
      canvas.drawCircle(p, strong ? 2.6 : 1.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}