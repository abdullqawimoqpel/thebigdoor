
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import 'package:confetti/confetti.dart';

class ProSplashScreen extends StatefulWidget {
  const ProSplashScreen({super.key});

  @override
  State<ProSplashScreen> createState() => _ProSplashScreenState();
}

class _ProSplashScreenState extends State<ProSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutQuint),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _confettiController = ConfettiController(duration: const Duration(seconds: 5));

    _playIntroAnimation();
  }

  Future<void> _playIntroAnimation() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      _confettiController.play();
    }

    _controller.forward();

    await Future.delayed(const Duration(seconds: 4));
    if (mounted) {
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      body: Stack(
        children: [
          // دوائر متحركة في الخلفية
          ..._buildAnimatedCircles(),

          // Confetti Effect
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Color(0xFF1E88E5),
              Color(0xFF64B5F6),
              Color(0xFF0D47A1),
              Colors.white,
              Colors.cyan,
            ],
            createParticlePath: _drawStar,
            numberOfParticles: 30,
            gravity: 0.05,
          ),

          // المحتوى الرئيسي
          Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ✅ هنـا ضع صورتك - سهل التعديل
                    _buildLogo(),

                    const SizedBox(height: 30),

                    // العنوان الرئيسي
                    _buildTitle(),

                    const SizedBox(height: 20),

                    // الوصف
                    _buildDescription(),

                    const SizedBox(height: 50),

                    // مؤشر التحميل
                    _buildAdvancedLoader(),

                    const SizedBox(height: 20),

                    // النسبة المئوية
                    _buildPercentageText(),
                  ],
                ),
              ),
            ),
          ),

          // زر تخطي
          _buildSkipButton(),
        ],
      ),
    );
  }

  // ✅ دالة الشعار - عدلها حسب صورتك
  Widget _buildLogo() {
    // ✅ الخيار 1: صورة من assets (الأفضل)
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
        // ✅ الصورة بشكل دائري مع إطار
        image: DecorationImage(
          image: AssetImage('assets/images/image.png'), // ✅ ضع مسار صورتك هنا
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 3,
          ),
        ),
      ),
    );

    // ✅ الخيار 2: صورة من الإنترنت
    /*
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
        image: DecorationImage(
          image: NetworkImage('https://example.com/your-logo.png'), // ✅ رابط صورتك
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.5),
            width: 3,
          ),
        ),
      ),
    );
    */

    // ✅ الخيار 3: أيقونة Flutter (بديل مؤقت)
    /*
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.5),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Icon(
        Icons.door_front_door_outlined,
        size: 80,
        color: Colors.white.withOpacity(0.9),
      ),
    );
    */
  }

  // ✅ دوال مساعدة لتحديث الصورة بسهولة
  void _updateLogoFromAsset(String assetPath) {
    // هذه الدالة لتحديث الصورة من assets
    setState(() {
      // سيتم إعادة بناء الواجهة بالصورة الجديدة
    });
  }

  void _updateLogoFromNetwork(String url) {
    // هذه الدالة لتحديث الصورة من رابط
    setState(() {
      // سيتم إعادة بناء الواجهة بالصورة الجديدة
    });
  }

  // دوائر متحركة في الخلفية
  List<Widget> _buildAnimatedCircles() {
    List<Widget> circles = [];

    for (int i = 0; i < 15; i++) {
      final delay = i * 100;
      final size = _random.nextDouble() * 150 + 50;
      final startX = _random.nextDouble() * MediaQuery.of(context).size.width;
      final startY = _random.nextDouble() * MediaQuery.of(context).size.height;

      circles.add(
        Positioned(
          left: startX - size / 2,
          top: startY - size / 2,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: Duration(seconds: _random.nextInt(10) + 10),
            curve: Curves.linear,
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(
                  sin(value * 2 * pi) * 30,
                  cos(value * 2 * pi) * 30,
                ),
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue.withOpacity(0.03),
                  ),
                ),
              );
            },
          ),
        ),
      );
    }

    return circles;
  }

  // العنوان مع تأثير تدرج
  Widget _buildTitle() {
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [
            Colors.white,
            const Color(0xFF64B5F6),
            const Color(0xFF1E88E5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(bounds);
      },
      child: Text(
        'الباب الكبير',
        style: GoogleFonts.cairo(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
          color: Colors.white,
        ),
      ),
    );
  }

  // الوصف
  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            const Color(0xFF1E88E5).withOpacity(0.1),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Text(
        'حجز تذاكر',
        style: GoogleFonts.cairo(
          fontSize: 18,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // مؤشر تحميل متطور
  Widget _buildAdvancedLoader() {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(seconds: 3),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // الخلفية
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 2,
                    ),
                  ),
                ),

                // الدائرة المتحركة
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CustomPaint(
                    painter: CircleProgressPainter(
                      progress: value,
                      color: const Color(0xFF1E88E5),
                    ),
                  ),
                ),

                // النص في المنتصف
                Text(
                  '${(value * 100).toInt()}%',
                  style: GoogleFonts.cairo(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildPercentageText() {
    return Container(); // فارغ لأن النسبة ظهرت في الدائرة
  }

  // زر تخطي
  Widget _buildSkipButton() {
    return Positioned(
      top: 50,
      right: 20,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(seconds: 1),
        curve: Curves.easeOut,
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(20 * (1 - value), 0),
              child: GestureDetector(
                onTap: _navigateToHome,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.15),
                        const Color(0xFF1E88E5).withOpacity(0.15),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'تخطي',
                        style: GoogleFonts.cairo(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // رسم النجمة للكونفيتي
  Path _drawStar(Size size) {
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < 2 * pi; step += degreesPerStep) {
      path.lineTo(
        halfWidth + externalRadius * cos(step),
        halfWidth + externalRadius * sin(step),
      );
      path.lineTo(
        halfWidth + internalRadius * cos(step + halfDegreesPerStep),
        halfWidth + internalRadius * sin(step + halfDegreesPerStep),
      );
    }
    path.close();
    return path;
  }
}

// كلاس لرسم دائرة التقدم
class CircleProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  CircleProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;

    // الخلفية
    final backgroundPaint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    canvas.drawCircle(center, radius - 4, backgroundPaint);

    // التقدم
    final progressPaint = Paint()
      ..shader = LinearGradient(
        colors: [color, Colors.cyan, color],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 4),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}