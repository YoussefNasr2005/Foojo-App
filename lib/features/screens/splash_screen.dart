import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:foojo_app/core/styles/app_colors.dart';
import 'package:foojo_app/routing/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late String _userName;
  late AnimationController _logoController;
  late AnimationController _iconController;
  late AnimationController _glowController;

  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _iconScale;
  late Animation<double> _iconRotation;
  late Animation<double> _glowOpacity;
  late Animation<double> _taglineOpacity;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _iconScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _iconController, curve: Curves.elasticOut),
    );

    _iconRotation = Tween<double>(
      begin: -0.5,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _iconController, curve: Curves.easeOut));

    _glowOpacity = Tween<double>(begin: 0.12, end: 0.28).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _userName = GoRouterState.of(context).extra as String? ?? '';
      _startAnimations();
    });
  }

  Future<void> _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 250));
    _iconController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _glowController.repeat(reverse: true);

    await Future.delayed(const Duration(milliseconds: 2500));

    if (mounted) {
      GoRouter.of(
        context,
      ).pushReplacementNamed(AppRoutes.homeScreen, extra: _userName);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _iconController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // نفس الـ colors من AppThemes بتاعك بالظبط
    final bgColor = isDark ? const Color(0xFF0A0A0A) : Colors.white;
    final textColor = isDark
        ? const Color(0xFFF5F5F5)
        : AppColors.secondaryColor;
    final taglineColor = isDark
        ? const Color(0xFF666666)
        : const Color(0xFF999999);
    final dotInactiveColor = isDark
        ? const Color(0xFF2A2A2A)
        : const Color(0xFFE0E0E0);

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Background glow — بيستخدم primaryColor من AppColors
          Positioned(
            bottom: -20,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _glowOpacity,
              builder: (_, _) => Center(
                child: Container(
                  width: 300,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryColor.withValues(
                      alpha: _glowOpacity.value,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Main content
          Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([_logoController, _iconController]),
              builder: (_, _) {
                return Opacity(
                  opacity: _logoOpacity.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo row
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _LogoLetter(text: 'F', color: textColor),
                            _LogoLetter(
                              text: 'o',
                              color: AppColors.primaryColor,
                            ),
                            // Bowl icon بيحل محل الـ 'o' التانية
                            Transform.rotate(
                              angle: _iconRotation.value,
                              child: Transform.scale(
                                scale: _iconScale.value,
                                child: _BowlIcon(
                                  primaryColor: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            _LogoLetter(text: 'j', color: textColor),
                            _LogoLetter(text: 'o', color: textColor),
                          ],
                        ),
                        const SizedBox(height: 14),
                        // Tagline
                        Opacity(
                          opacity: _taglineOpacity.value,
                          child: Text(
                            'T A S T E  T H E  M O M E N T',
                            style: GoogleFonts.inter(
                              color: taglineColor,
                              fontSize: 9,
                              letterSpacing: 3,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Progress dots
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _logoController,
              builder: (_, _) => Opacity(
                opacity: _taglineOpacity.value,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Dot(active: true, inactiveColor: dotInactiveColor),
                    const SizedBox(width: 6),
                    _Dot(active: false, inactiveColor: dotInactiveColor),
                    const SizedBox(width: 6),
                    _Dot(active: false, inactiveColor: dotInactiveColor),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Logo Letter ─────────────────────────────────────────────────────────────

class _LogoLetter extends StatelessWidget {
  final String text;
  final Color color;

  const _LogoLetter({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    // نستخدم GoogleFonts.inter زي باقي الـ app
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 44,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: -0.5,
        height: 1,
      ),
    );
  }
}

// ─── Bowl Icon ────────────────────────────────────────────────────────────────

class _BowlIcon extends StatelessWidget {
  final Color primaryColor;

  const _BowlIcon({required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 44,
      child: CustomPaint(painter: _BowlPainter(primaryColor: primaryColor)),
    );
  }
}

class _BowlPainter extends CustomPainter {
  final Color primaryColor;

  _BowlPainter({required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    final darkColor = Color.lerp(primaryColor, Colors.black, 0.25)!;
    const green = Color(0xFF4CAF50);
    final highlight = Colors.white.withValues(alpha: 0.25);

    final cx = size.width / 2;
    final cy = size.height * 0.58;

    // Top ellipse
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: size.width * 0.9,
        height: size.height * 0.38,
      ),
      Paint()..color = primaryColor,
    );

    // Bottom half
    canvas.drawPath(
      Path()
        ..moveTo(cx - size.width * 0.45, cy)
        ..quadraticBezierTo(
          cx - size.width * 0.45,
          cy + size.height * 0.38,
          cx,
          cy + size.height * 0.38,
        )
        ..quadraticBezierTo(
          cx + size.width * 0.45,
          cy + size.height * 0.38,
          cx + size.width * 0.45,
          cy,
        )
        ..close(),
      Paint()..color = darkColor,
    );

    // Rim
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: size.width * 0.9,
        height: size.height * 0.22,
      ),
      Paint()..color = primaryColor,
    );

    // Leaf
    canvas.drawPath(
      Path()
        ..moveTo(cx - size.width * 0.1, cy - size.height * 0.22)
        ..quadraticBezierTo(
          cx,
          cy - size.height * 0.52,
          cx + size.width * 0.1,
          cy - size.height * 0.22,
        ),
      Paint()
        ..color = green
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Highlight
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - size.width * 0.18, cy - size.height * 0.05),
        width: size.width * 0.18,
        height: size.height * 0.1,
      ),
      Paint()..color = highlight,
    );
  }

  @override
  bool shouldRepaint(_BowlPainter old) => old.primaryColor != primaryColor;
}

// ─── Dot ──────────────────────────────────────────────────────────────────────

class _Dot extends StatelessWidget {
  final bool active;
  final Color inactiveColor;

  const _Dot({required this.active, required this.inactiveColor});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: active ? 16 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: active ? AppColors.primaryColor : inactiveColor,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
