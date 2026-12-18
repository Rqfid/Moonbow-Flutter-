import 'package:flutter/material.dart';

import '../core/theme/moonbow_theme.dart';
import '../core/widgets/glass_card.dart';
import '../state/app_state.dart';

/// Penampung untuk halaman yang belum dipindahkan dari versi web.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.page});

  final MoonbowPage page;

  @override
  Widget build(BuildContext context) {
    final p = MoonbowPalette.of(context);
    final t = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 32),
          child: Column(
            children: [
              Icon(page.icon, size: 40, color: moonbowGold),
              const SizedBox(height: 14),
              Text(
                page.label,
                style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Halaman ini belum dipindahkan dari versi web. '
                'Dia akan hadir di fase berikutnya.',
                textAlign: TextAlign.center,
                style: t.bodyMedium?.copyWith(color: p.textSecondary, height: 1.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
