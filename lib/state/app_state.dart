import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/doc_store.dart';

/// Urutan sama dengan sidebar versi web.
enum MoonbowPage {
  welcome,
  moodboard,
  cashflow,
  intention,
  nospend,
  saving,
  reward,
  annual,
  reflection,
}

extension MoonbowPageInfo on MoonbowPage {
  String get label => switch (this) {
        MoonbowPage.welcome => 'Welcome',
        MoonbowPage.moodboard => 'Moodboard',
        MoonbowPage.cashflow => 'Cash Flow',
        MoonbowPage.intention => 'Intention',
        MoonbowPage.nospend => 'No Spend',
        MoonbowPage.saving => 'Saving',
        MoonbowPage.reward => 'Reward',
        MoonbowPage.annual => 'Annual',
        MoonbowPage.reflection => 'Reflection',
      };

  IconData get icon => switch (this) {
        MoonbowPage.welcome => Icons.home_outlined,
        MoonbowPage.moodboard => Icons.dashboard_customize_outlined,
        MoonbowPage.cashflow => Icons.account_balance_wallet_outlined,
        MoonbowPage.intention => Icons.spa_outlined,
        MoonbowPage.nospend => Icons.nightlight_outlined,
        MoonbowPage.saving => Icons.savings_outlined,
        MoonbowPage.reward => Icons.card_giftcard,
        MoonbowPage.annual => Icons.calendar_month_outlined,
        MoonbowPage.reflection => Icons.auto_stories_outlined,
      };
}

final currentPageProvider = StateProvider<MoonbowPage>((ref) => MoonbowPage.welcome);

/// Memakai kunci `darkMode` yang sama dengan versi web (true/false).
class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'darkMode';

  @override
  ThemeMode build() {
    final saved = ref.read(docStoreProvider).read(_key);
    return saved == true ? ThemeMode.dark : ThemeMode.light;
  }

  void toggle() {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    ref.read(docStoreProvider).write(_key, next == ThemeMode.dark);
    state = next;
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
