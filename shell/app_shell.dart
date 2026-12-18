import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/moonbow_theme.dart';
import '../core/widgets/moon_phase_icon.dart';
import '../features/placeholder_page.dart';
import '../features/welcome/welcome_page.dart';
import '../state/app_state.dart';

const double kWideBreakpoint = 900;
const double kContentMaxWidth = 760;

/// HP: drawer dengan tombol burger. Layar lebar: sidebar tetap di kiri dan
/// konten di tengah dengan lebar maksimum.
class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(currentPageProvider);
    final wide = MediaQuery.sizeOf(context).width >= kWideBreakpoint;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final content = AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: KeyedSubtree(key: ValueKey(page), child: _pageFor(page)),
    );

    return MoonbowBackground(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Moonbow'),
          actions: [
            IconButton(
              tooltip: isDark ? 'Mode terang' : 'Mode gelap',
              icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
              onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            ),
          ],
        ),
        drawer: wide ? null : const Drawer(child: SidebarMenu()),
        body: wide
            ? Row(
                children: [
                  const SizedBox(width: 264, child: SidebarMenu()),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
                        child: content,
                      ),
                    ),
                  ),
                ],
              )
            : content,
      ),
    );
  }

  Widget _pageFor(MoonbowPage page) => switch (page) {
        MoonbowPage.welcome => const WelcomePage(),
        _ => PlaceholderPage(page: page),
      };
}

class SidebarMenu extends ConsumerWidget {
  const SidebarMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentPageProvider);

    void select(MoonbowPage item) {
      ref.read(currentPageProvider.notifier).state = item;
      final scaffold = Scaffold.maybeOf(context);
      if (scaffold != null && scaffold.isDrawerOpen) scaffold.closeDrawer();
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
            child: Row(
              children: [
                const MoonPhaseIcon(phase: 3, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Moonbow',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          for (final item in MoonbowPage.values)
            _SidebarItem(
              page: item,
              selected: item == current,
              onTap: () => select(item),
            ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.page,
    required this.selected,
    required this.onTap,
  });

  final MoonbowPage page;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = MoonbowPalette.of(context);
    final shape = BorderRadius.circular(14);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: selected ? p.glassFill : Colors.transparent,
        borderRadius: shape,
        child: InkWell(
          borderRadius: shape,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: selected
                ? BoxDecoration(
                    borderRadius: shape,
                    border: Border.all(color: moonbowGold.withAlpha(140)),
                  )
                : null,
            child: Row(
              children: [
                Icon(
                  page.icon,
                  size: 20,
                  color: selected ? moonbowGold : p.textSecondary,
                ),
                const SizedBox(width: 14),
                Text(
                  page.label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? p.textPrimary : p.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
