import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeIn;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeIn = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

    _initVideo();
  }

  Future<void> _initVideo() async {
    _controller =
        VideoPlayerController.asset('assets/videos/penguin_greeting.mp4');
    await _controller.initialize();
    await _controller.setVolume(0);
    await _controller.setLooping(false);
    await _controller.play();

    if (!mounted) return;
    setState(() => _videoReady = true);
    _fadeCtrl.forward();

    // الانتقال تلقائي بعد انتهاء الفيديو + 500ms
    final duration = _controller.value.duration;
    Future.delayed(duration + const Duration(milliseconds: 500), _goHome);
  }

  void _goHome() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondary) => const HomeScreen(),
        transitionsBuilder: (context, anim, secondary, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Center(
        child: FadeTransition(
          opacity: _fadeIn,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // فيديو البطريق
              Builder(
                builder: (context) {
                  final size = MediaQuery.sizeOf(context);
                  final videoSize = (size.shortestSide * 0.55).clamp(240.0, 480.0);
                  return SizedBox(
                    width: videoSize,
                    height: videoSize,
                    child: _videoReady
                        ? VideoPlayer(_controller)
                        : const SizedBox.shrink(),
                  );
                },
              ),
              const SizedBox(height: 24),

              // نص الترحيب
              Text(
                'Hey there! 👋',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Ready to study together?",
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: const Color(0xFF6B7280),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),

              // زرار للي عايز يتخطى
              TextButton(
                onPressed: _goHome,
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF9CA3AF),
                ),
                child: Text(
                  'Skip',
                  style: GoogleFonts.inter(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
