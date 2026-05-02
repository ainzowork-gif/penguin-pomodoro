import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/providers/timer_provider.dart';
import 'widgets/penguin_animation_widget.dart';
import 'widgets/timer_display_widget.dart';
import 'widgets/control_buttons_widget.dart';
import 'widgets/session_counter_widget.dart';
import 'widgets/settings_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<PomodoroTimerState>(pomodoroTimerProvider, (prev, next) {
      if (next.justCompleted) {
        final msg = next.phase == PomodoroPhase.breakTime
            ? '🎉 Focus done! Enjoy your break.'
            : '✅ Break over! Great work today.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg, style: GoogleFonts.inter()),
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF1F2937),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    });

    final phase = ref.watch(pomodoroTimerProvider.select((s) => s.phase));
    final status = ref.watch(pomodoroTimerProvider.select((s) => s.status));

    final phaseLabel = status == TimerStatus.idle
        ? 'Ready to focus?'
        : phase == PomodoroPhase.focus
            ? 'Focus time  📚'
            : 'Break time  ☕';

    final labelColor = phase == PomodoroPhase.focus
        ? const Color(0xFF2563EB)
        : const Color(0xFF16A34A);

    final labelBg = phase == PomodoroPhase.focus
        ? const Color(0xFFEFF6FF)
        : const Color(0xFFF0FDF4);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🐧', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              'Penguin Pomodoro',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1F2937),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.tune_rounded,
              color: Color(0xFF6B7280),
              size: 22,
            ),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const SettingsDialog(),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Phase badge
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                  decoration: BoxDecoration(
                    color: status == TimerStatus.idle
                        ? const Color(0xFFF3F4F6)
                        : labelBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    phaseLabel,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: status == TimerStatus.idle
                          ? const Color(0xFF6B7280)
                          : labelColor,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Penguin animation
                const PenguinAnimationWidget(),
                const SizedBox(height: 8),

                // Timer
                const TimerDisplayWidget(),
                const SizedBox(height: 8),

                // Sessions
                const SessionCounterWidget(),
                const SizedBox(height: 32),

                // Controls
                const ControlButtonsWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
