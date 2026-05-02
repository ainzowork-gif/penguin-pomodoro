import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/providers/timer_provider.dart';

class SessionCounterWidget extends ConsumerWidget {
  const SessionCounterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      pomodoroTimerProvider.select((s) => s.sessionsCompleted),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        (count > 8 ? 8 : count) + 1,
        (i) {
          if (i < count && i < 8) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: _Tomato(filled: true),
            );
          }
          if (count > 8 && i == 8) {
            return Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Text(
                '+${count - 8}',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6B7280),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _Tomato extends StatelessWidget {
  final bool filled;
  const _Tomato({required this.filled});

  @override
  Widget build(BuildContext context) {
    return Text(
      '🍅',
      style: TextStyle(
        fontSize: 18,
        color: filled ? null : Colors.grey.withValues(alpha: 0.3),
      ),
    );
  }
}
