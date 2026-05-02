import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/providers/timer_provider.dart';

class ControlButtonsWidget extends ConsumerWidget {
  const ControlButtonsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      pomodoroTimerProvider.select((s) => s.status),
    );
    final notifier = ref.read(pomodoroTimerProvider.notifier);
    final isRunning = status == TimerStatus.running;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Reset
        _IconBtn(
          icon: Icons.refresh_rounded,
          onTap: notifier.reset,
          tooltip: 'Reset',
        ),
        const SizedBox(width: 16),
        // Start / Pause — primary button
        GestureDetector(
          onTap: isRunning ? notifier.pause : notifier.start,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            decoration: BoxDecoration(
              color: isRunning
                  ? const Color(0xFF1F2937)
                  : const Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: (isRunning
                          ? const Color(0xFF1F2937)
                          : const Color(0xFF3B82F6))
                      .withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Text(
                  isRunning ? 'Pause' : (status == TimerStatus.paused ? 'Resume' : 'Start'),
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Skip to next phase
        _IconBtn(
          icon: Icons.skip_next_rounded,
          onTap: () => ref.read(pomodoroTimerProvider.notifier).reset(),
          tooltip: 'Skip',
        ),
      ],
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  const _IconBtn({
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, size: 22, color: const Color(0xFF6B7280)),
        ),
      ),
    );
  }
}
