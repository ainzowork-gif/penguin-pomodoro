import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/providers/timer_provider.dart';

class TimerDisplayWidget extends ConsumerWidget {
  const TimerDisplayWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final time = ref.watch(
      pomodoroTimerProvider.select((s) => s.formattedTime),
    );
    final phase = ref.watch(
      pomodoroTimerProvider.select((s) => s.phase),
    );
    final status = ref.watch(
      pomodoroTimerProvider.select((s) => s.status),
    );

    final color = status == TimerStatus.idle
        ? const Color(0xFF9CA3AF)
        : phase == PomodoroPhase.focus
            ? const Color(0xFF1F2937)
            : const Color(0xFF16A34A);

    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 400),
      style: GoogleFonts.spaceGrotesk(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: -2,
      ),
      child: Text(time),
    );
  }
}
