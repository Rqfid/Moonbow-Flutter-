import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/moonbow_theme.dart';
import '../../core/widgets/glass_card.dart';
import '../../state/app_state.dart';

class _Guide {
  const _Guide(this.page, this.title, this.desc);

  final MoonbowPage page;
  final String title;
  final String desc;
}

// Salinan dari kartu "Cara Bernavigasi" di versi web.
const _guides = <_Guide>[
  _Guide(
    MoonbowPage.moodboard,
    'Moodboard — Visualisasikan Tujuanmu',
    'Unggah gambar yang menginspirasi ketenangan finansial. Tetapkan milestone. '
        'Buat vision board-mu sendiri.',
  ),
  _Guide(
    MoonbowPage.cashflow,
    'Cash Flow — Pelacakan Uang Harian',
    'Catat pemasukan & pengeluaran harian. Tandai moodmu. Refleksi pola setiap minggu.',
  ),
  _Guide(
    MoonbowPage.intention,
    'Spend with Intention — Jeda & Tanyakan Diri',
    'Pisahkan Needs, Wants, dan Joys. Refleksi dulu sebelum membeli. '
        'Latih kesadaran dalam berbelanja.',
  ),
  _Guide(
    MoonbowPage.nospend,
    'No Spend Challenge — Uji Kedisiplinanmu',
    'Tetapkan hari-hari tanpa belanja. Lacak komitmenmu. Bangun otot finansialmu.',
  ),
  _Guide(
    MoonbowPage.saving,
    'Saving Tracker — Perjalanan Bulan',
    'Buat tujuan menabung. Isi fase bulan setiap kali menabung. '
        'Lihat perjalananmu menuju target.',
  ),
  _Guide(
    MoonbowPage.reward,
    'Reward — Rayakan Kemenanganmu',
    'Pasang reward untuk challenge yang kamu selesaikan, atau hadiahi dirimu '
        'atas pencapaian pribadi. Kamu pantas dirayakan.',
  ),
  _Guide(
    MoonbowPage.annual,
    'Annual Overview — Gambaran Besar',
    'Lihat progres tahunanmu. Bandingkan pemasukan dengan pengeluaran. '
        'Rayakan total yang berhasil ditabung.',
  ),
  _Guide(
    MoonbowPage.reflection,
    'Reflection — Belajar & Bertumbuh',
    'Tuliskan perjalananmu. Apa yang kamu pelajari? Bagaimana kamu bertumbuh?',
  ),
];

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = MoonbowPalette.of(context);
    final t = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        const SizedBox(height: 8),
        Center(
          child: Image.asset('assets/brand/moonbow_logo.png', width: 112, height: 112),
        ),
        const SizedBox(height: 16),
        Text(
          'Selamat Datang di Moonbow',
          textAlign: TextAlign.center,
          style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(
          'Menemukan lengkung cahayamu di tengah gelap',
          textAlign: TextAlign.center,
          style: t.titleMedium?.copyWith(
            fontStyle: FontStyle.italic,
            color: p.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(
                text: 'Financial Wellness Journal',
                style: TextStyle(fontWeight: FontWeight.w700, color: moonbowGold),
              ),
              TextSpan(
                text: '  •  Tracker · Jurnal · Ruang Refleksi',
                style: TextStyle(color: p.textSecondary),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 22),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
          child: Column(
            children: [
              Text(
                '“Moonbow adalah pelangi langka yang muncul di malam hari — lembut, '
                'bukan mencolok. Keuanganmu pun layak diperlakukan selembut itu.”',
                textAlign: TextAlign.center,
                style: t.bodyLarge?.copyWith(fontStyle: FontStyle.italic, height: 1.6),
              ),
              const SizedBox(height: 10),
              Text(
                '— Prinsip Moonbow',
                style: t.bodySmall?.copyWith(color: moonbowGold, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'Cara Bernavigasi',
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 14),
        for (final g in _guides)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              onTap: () => ref.read(currentPageProvider.notifier).state = g.page,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(g.page.icon, color: moonbowGold, size: 24),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          g.title,
                          style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          g.desc,
                          style: t.bodyMedium?.copyWith(color: p.textSecondary, height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
