import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _dropController;
  late AnimationController _rippleController;
  late AnimationController _textController;
  late AnimationController _loadingController;

  late Animation<double> _dropY;
  late Animation<double> _dropScale;

  late Animation<double> _ripple1Scale;
  late Animation<double> _ripple1Opacity;
  late Animation<double> _ripple2Scale;
  late Animation<double> _ripple2Opacity;
  late Animation<double> _ripple3Scale;
  late Animation<double> _ripple3Opacity;

  late Animation<double> _titleFade;
  late Animation<double> _titleSpacing;
  late Animation<double> _subtitleFade;
  late Animation<double> _loadingFade;

  @override
  void initState() {
    super.initState();

    // Drop controller — bounce fall
    _dropController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // Ripple controller
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    // Text build-in controller
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    // Loading bar controller — loops
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    // Drop falls from top with bounce
    _dropY = Tween<double>(begin: -280, end: 0).animate(
      CurvedAnimation(parent: _dropController, curve: Curves.bounceOut),
    );

    // Drop scales up slightly on fall
    _dropScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _dropController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    // Ripple 1 — fastest
    _ripple1Scale = Tween<double>(begin: 0.3, end: 2.8).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );
    _ripple1Opacity = Tween<double>(begin: 0.7, end: 0.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );

    // Ripple 2 — medium
    _ripple2Scale = Tween<double>(begin: 0.2, end: 2.0).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
      ),
    );
    _ripple2Opacity = Tween<double>(begin: 0.5, end: 0.0).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
      ),
    );

    // Ripple 3 — slowest
    _ripple3Scale = Tween<double>(begin: 0.1, end: 1.4).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );
    _ripple3Opacity = Tween<double>(begin: 0.4, end: 0.0).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );

    // Title letter spacing builds in
    _titleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );
    _titleSpacing = Tween<double>(begin: 0.0, end: 8.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    // Subtitle fades in after title
    _subtitleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );

    // Loading bar fades in
    _loadingFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    _runSequence();
  }

  void _runSequence() async {
    // Small pause before drop
    await Future.delayed(const Duration(milliseconds: 400));

    // Drop falls
    _dropController.forward();

    // Wait for drop to land
    await Future.delayed(const Duration(milliseconds: 850));

    // Ripples spread on impact
    _rippleController.forward();

    // Text builds in after ripple starts
    await Future.delayed(const Duration(milliseconds: 300));
    _textController.forward();

    // Navigate to login after everything settles
    await Future.delayed(const Duration(milliseconds: 2400));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    _dropController.dispose();
    _rippleController.dispose();
    _textController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.red,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Drop + Ripple stack
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Ripple rings
                    AnimatedBuilder(
                      animation: _rippleController,
                      builder: (context, child) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            // Ripple 1
                            Transform.scale(
                              scale: _ripple1Scale.value,
                              child: Opacity(
                                opacity: _ripple1Opacity.value.clamp(0.0, 1.0),
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Ripple 2
                            Transform.scale(
                              scale: _ripple2Scale.value,
                              child: Opacity(
                                opacity: _ripple2Opacity.value.clamp(0.0, 1.0),
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.6,
                                      ),
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Ripple 3
                            Transform.scale(
                              scale: _ripple3Scale.value,
                              child: Opacity(
                                opacity: _ripple3Opacity.value.clamp(0.0, 1.0),
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.35,
                                      ),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    // Falling blood drop
                    AnimatedBuilder(
                      animation: _dropController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _dropY.value),
                          child: Transform.scale(
                            scale: _dropScale.value,
                            child: CustomPaint(
                              painter: _BloodDropPainter(),
                              size: const Size(64, 82),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // BLOODLINK text builds in with letter spacing
              AnimatedBuilder(
                animation: _textController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _titleFade.value,
                    child: Column(
                      children: [
                        // Title
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'BLOOD',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                letterSpacing: _titleSpacing.value,
                              ),
                            ),
                            Text(
                              'LINK',
                              style: GoogleFonts.poppins(
                                color: Colors.white.withValues(alpha: 0.55),
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                letterSpacing: _titleSpacing.value,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        // Thin white divider
                        Container(
                          width: 100,
                          height: 1.5,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Tagline fades in after title
                        Opacity(
                          opacity: _subtitleFade.value,
                          child: Text(
                            'SAVING LIVES, TOGETHER',
                            style: GoogleFonts.poppins(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 3.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const Spacer(flex: 2),

              // Loading bar at bottom
              AnimatedBuilder(
                animation: _textController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _loadingFade.value,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 48),
                      child: Column(
                        children: [
                          // Animated loading bar
                          AnimatedBuilder(
                            animation: _loadingController,
                            builder: (context, child) {
                              return SizedBox(
                                width: 140,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(2),
                                  child: LinearProgressIndicator(
                                    value: _loadingController.value,
                                    backgroundColor: Colors.white.withValues(
                                      alpha: 0.2,
                                    ),
                                    color: Colors.white,
                                    minHeight: 3,
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Initializing operations...',
                            style: GoogleFonts.poppins(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 9,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Blood drop shape painter — white drop on red background
class _BloodDropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Shadow/glow beneath drop
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final dropPath = Path();
    dropPath.moveTo(w / 2, 0);
    dropPath.cubicTo(w * 0.95, h * 0.38, w, h * 0.62, w / 2, h);
    dropPath.cubicTo(0, h * 0.62, w * 0.05, h * 0.38, w / 2, 0);
    dropPath.close();

    canvas.drawPath(dropPath, shadowPaint);

    // White drop fill
    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawPath(dropPath, fillPaint);

    // Subtle shine highlight
    final shinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    final shinePath = Path();
    shinePath.moveTo(w * 0.34, h * 0.14);
    shinePath.cubicTo(
      w * 0.22,
      h * 0.28,
      w * 0.26,
      h * 0.42,
      w * 0.36,
      h * 0.38,
    );
    shinePath.cubicTo(
      w * 0.44,
      h * 0.34,
      w * 0.46,
      h * 0.18,
      w * 0.34,
      h * 0.14,
    );
    shinePath.close();
    canvas.drawPath(shinePath, shinePaint);

    // Small red heart inside drop
    final heartPaint = Paint()
      ..color = AppColors.red
      ..style = PaintingStyle.fill;

    final cx = w / 2;
    final cy = h * 0.52;
    final heartSize = w * 0.22;

    final heartPath = Path();
    heartPath.moveTo(cx, cy + heartSize * 0.8);
    heartPath.cubicTo(
      cx - heartSize * 1.4,
      cy,
      cx - heartSize * 1.4,
      cy - heartSize,
      cx,
      cy - heartSize * 0.3,
    );
    heartPath.cubicTo(
      cx + heartSize * 1.4,
      cy - heartSize,
      cx + heartSize * 1.4,
      cy,
      cx,
      cy + heartSize * 0.8,
    );
    heartPath.close();
    canvas.drawPath(heartPath, heartPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
